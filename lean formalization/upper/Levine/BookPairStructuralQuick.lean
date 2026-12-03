import Levine.BookPairPriceProgramCuts
import Mathlib.Tactic.Ring

/-! A joint lookup reads the ledger once for both the cost and the next slot. Appending an edge updates the prefix code by one arithmetic operation. -/
namespace Levine.BookPair.PriceSearch.ProgramReplay
open Program
open private PriceLedger.binaryIndex from Levine.BookPairPriceProgram
open private decodeCap from Levine.BookPairNumericTicket
set_option maxHeartbeats 900000

def digit (e : Edge) := 256*e.1.val+16*e.2.1+e.2.2

def nextKey (k weight : ℕ) (e : Edge) := k+weight*(2047+digit e)

theorem tag_append (pre : List Edge) (e : Edge) :
    tag (pre++[e])=nextKey (tag pre) (2048^pre.length) e := by
  induction pre with
  | nil => simp [tag,nextKey,digit];omega
  | cons a xs ih =>
    simp only [List.cons_append,tag,List.length_cons,pow_succ,ih,nextKey,digit]
    ring

def indexFor (L : PriceLedger) (pre : List Edge) (key : Nat) : Option Nat :=
  match pre with
  | [] => none
  | [e] => L.proposed [e]
  | _::_::_ => do
    let j ← if L.hashReady then L.hashJoint key else PriceLedger.binaryIndex L key 24 0 L.jointCount
    if j<L.jointCount then some (8*L.singleWidth+j) else none

theorem index_ok (L : PriceLedger) (pre : List Edge) : indexFor L pre (tag pre)=L.proposed pre := by
  rcases pre with _|⟨e,_|⟨f,fs⟩⟩ <;> rfl

def quote (L : PriceLedger) (pre : List Edge) (key : ℕ) : Option (ℤ × Fin 8) := do
  let j ← indexFor L pre key
  if j<L.ticketCount then
    let z := L.numericCell j
    let agrees := if j<8*L.singleWidth then (L.numericTicket j).terms==pre else
      bounded 8 pre && ((z >>> 35)==key)
    if agrees then some (128*(Int.ofNat (z%16777216)-2097152),Fin.ofNat 8 (z >>> 32)) else none
  else none

theorem quote_ok (L : PriceLedger) (pre : List Edge) {fee : ℤ} {u : Fin 8}
    (ok : quote L pre (tag pre)=some (fee,u)) :
    L.rawCost pre=some fee ∧ L.rawNext pre=u := by
  rcases pre with _|⟨e,es⟩
  · simp [quote,indexFor] at ok
  let pre := e::es
  change L.rawCost pre=some fee ∧ L.rawNext pre=u
  change quote L pre (tag pre)=_ at ok
  simp only [quote,index_ok] at ok
  cases key : L.proposed pre with
  | none => simp [key] at ok
  | some j =>
    rw [key] at ok
    change (if j<L.ticketCount then if L.rawTermsAgree j pre then some (decodeCap (L.numericCell j),Fin.ofNat 8 (L.numericCell j >>> 32)) else none else none)=_ at ok
    split at ok <;> rename_i hj
    · change (if L.rawTermsAgree j pre then some (_,_) else none)=_ at ok
      split at ok <;> rename_i agree
      · obtain ⟨f,s⟩ := Prod.mk.inj (Option.some.inj ok)
        constructor
        · simp [PriceLedger.rawCost,PriceLedger.rawLookup,key,hj,agree]
          exact f
        · change (match L.proposed pre with
                  | none => 0 | some i => Fin.ofNat 8 (L.numericCell i >>> 32))=u
          rwa [key]
      · contradiction
    · contradiction


open private scan_mono from Levine.BookPairPriceProgramCuts

def walk (L : PriceLedger) (data : Array Nat) (saved : SearchPosition → Bool) :
    Nat → Nat → List Edge → List (Fin 8) → Int → Fin 8 → Nat → Nat → Bool
  | 0,_,_,todo,spent,_,_,_ => decide (spent+L.rawTail todo≤target)
  | fuel+1,m,pre,todo,spent,u,key,weight =>
    if spent+L.rawTail todo≤target then true else
      if saved ⟨fuel+1,m,pre,todo,spent⟩ then true else
        let rest := todo.erase u
        let allowance := target-L.rawTail rest
        if u∈todo ∧ 0<m then
          scan (allowance-spent) (fun a => (expansions L.count m a.term).all fun f =>
            let e := f.edge u
            let p := pre++[e]
            let child := nextKey key weight e
            match quote L p child with
            | none => false
            | some (z,v) => if z≤allowance then true else
                walk L data saved fuel f.count p rest z v child (2048*weight)) (L.rawOrder data u)
        else false

theorem cheap (L : PriceLedger) (data : Array Nat) (fuel m : Nat) (pre : List Edge)
    (todo : List (Fin 8)) (z : Int) (h : z+L.rawTail todo≤target) :
    L.rawCheck data fuel m pre todo z=true := by
  cases fuel <;> simp [PriceLedger.rawCheck,h]

theorem walk_ok (L : PriceLedger) (data : Array Nat) (saved : SearchPosition → Bool)
    (valid : ∀ s,saved s=true → s.Tested L data) (fuel m : Nat) (pre : List Edge)
    (todo : List (Fin 8)) (spent : Int)
    (ok : walk L data saved fuel m pre todo spent (L.rawNext pre) (tag pre) (2048^pre.length)=true) :
    L.rawCheck data fuel m pre todo spent=true := by
  induction fuel generalizing m pre todo spent with
  | zero => exact ok
  | succ fuel ih =>
    by_cases h : spent+L.rawTail todo≤target
    · exact cheap _ _ _ _ _ _ _ h
    simp only [walk,h,if_false] at ok
    by_cases used : saved ⟨fuel+1,m,pre,todo,spent⟩=true
    · exact valid _ used
    rw [if_neg used] at ok
    simp only [PriceLedger.rawCheck,h,if_false]
    by_cases chosen : L.rawNext pre∈todo ∧ 0<m
    · rw [if_pos chosen] at ok ⊢
      refine scan_mono _ _ _ ?_ _ ok
      intro a yes
      apply List.all_eq_true.mpr
      intro f mem
      have single := List.all_eq_true.mp yes f mem
      let p := pre++[f.edge (L.rawNext pre)]
      let todo' := todo.erase (L.rawNext pre)
      rw [←tag_append] at single
      cases q : quote L p (tag p) with
      | none => simp only [p] at q; simp only [q,Bool.false_eq_true] at single
      | some cell =>
        obtain ⟨z,v⟩ := cell
        obtain ⟨cost,slot⟩ := quote_ok L p q
        change (match L.rawCost p with
                | none => false | some z => L.rawCheck data fuel f.count p todo' z)=true
        rw [cost]
        change (match quote L p (tag p) with
                | none => false | some (z,v) => if z≤target-L.rawTail todo' then true else
                    walk L data saved fuel f.count p todo' z v (tag p) (2048*2048^pre.length))=true at single
        rw [q] at single
        by_cases fits : z≤target-L.rawTail todo'
        · exact cheap _ _ _ _ _ _ _ (by omega)
        · simp only [fits,if_false] at single
          apply ih _ _ _ _
          rw [slot]
          have pw : 2048^p.length=2048*2048^pre.length := by simp [p,pow_succ,Nat.mul_comm]
          rwa [pw]
    · simp only [chosen,if_false,Bool.false_eq_true] at ok

def SearchPosition.fast (s : SearchPosition) (L : PriceLedger) (data : Array Nat)
    (saved : SearchPosition → Bool) :=
  walk L data saved s.fuel s.count s.edges s.remaining s.spent (L.rawNext s.edges) (tag s.edges) (2048^s.edges.length)

theorem certified (L : PriceLedger) (data : Array Nat) (s : SearchPosition)
    (ok : SearchPosition.fast s L data (fun _ => false)=true) : s.Tested L data :=
  walk_ok L data _ (by simp) _ _ _ _ _ ok

theorem withSaved {L : PriceLedger} {data : Array Nat} (known : Saved L data) (s : SearchPosition)
    (ok : SearchPosition.fast s L data known.test=true) : s.Tested L data :=
  walk_ok L data _ (fun t h => by
    obtain ⟨v,inc,e⟩ := List.any_eq_true.mp h
    exact of_decide_eq_true e ▸ known.correct v inc) _ _ _ _ _ ok

end Levine.BookPair.PriceSearch.ProgramReplay
