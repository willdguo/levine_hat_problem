import Levine.BookPairStructuralQuick
import Mathlib.Data.List.FinRange

/-! Each of the eight sorted price lists is stored as consecutive 32-bit integers. A single comparison against the original ledger validates the ordering for every subtree that reads the list. -/

namespace Levine.BookPair.PriceSearch.ProgramReplay
open Program

structure Rack where
  width : Nat
  rows : Array Nat

def Rack.code (r : Rack) (u : Fin 8) := r.rows[u.val]!

def wordRank (u : Fin 8) (z : Nat) : Rank :=
  ⟨(u,(z >>> 4)%16,z%16),128*(Int.ofNat ((z >>> 8)%16777216)-2097152)⟩

def unpackRanks (u : Fin 8) : Nat → Nat → List Rank
  | 0,_ => []
  | n+1,x => wordRank u x::unpackRanks u n (x >>> 32)

def sameRanks : List Rank → List Rank → Bool
  | [],[] => true
  | p::ps,q::qs => (p.term==q.term) && (p.fee==q.fee) && sameRanks ps qs
  | _,_ => false

theorem sameRanks_sound {xs ys} (h : sameRanks xs ys=true) : xs=ys := by
  induction xs generalizing ys with
  | nil => cases ys with | nil => rfl | cons => contradiction
  | cons p xs ih =>
    cases ys with
    | nil => contradiction
    | cons q ys =>
      rcases p with ⟨t,v⟩
      rcases q with ⟨s,w⟩
      simp only [sameRanks,Bool.and_eq_true,beq_iff_eq] at h
      rw [h.1.1,h.1.2,ih h.2]

def Rack.valid (r : Rack) (L : PriceLedger) (data : Array Nat) :=
  (List.finRange 8).all fun u => sameRanks (unpackRanks u r.width (r.code u)) (L.rawOrder data u)

theorem Rack.agrees (r : Rack) (L : PriceLedger) (data : Array Nat) (h : r.valid L data=true) (u : Fin 8) :
    unpackRanks u r.width (r.code u)=L.rawOrder data u :=
  sameRanks_sound (List.all_eq_true.mp h u (List.mem_finRange u))

def scanCodes (limit : Int) (test : Rank → Bool) (u : Fin 8) : Nat → Nat → Bool
  | 0,_ => true
  | n+1,z =>
    let row := wordRank u z
    if row.fee≤limit then true else test row && scanCodes limit test u n (z >>> 32)

theorem scanCodes_eq (limit : Int) (test : Rank → Bool) (u : Fin 8) (n z : Nat) :
    scanCodes limit test u n z=scan limit test (unpackRanks u n z) := by
  induction n generalizing z with
  | zero => rfl
  | succ n ih => simp only [scanCodes,unpackRanks,scan,ih]

def forNames (k m v : Nat) (q : Nat → Bool) :=
  if v<k then q v else (List.range' k (m+2-k)).all q

theorem forNames_eq (k m v : Nat) (q : Nat → Bool) :
    forNames k m v q=(endpoints k m v).all q := by
  by_cases h : v<k <;> simp [forNames,endpoints,h]

def forSteps (k m : Nat) (e : Edge) (f : Step → Bool) :=
  forNames k m e.2.1 fun a => forNames k m e.2.2 fun b =>
    ((read m a b).map f).getD true

theorem forSteps_eq (k m : Nat) (e : Edge) (f : Step → Bool) :
    forSteps k m e f=(expansions k m e).all f := by
  simp only [forSteps,forNames_eq,expansions,List.all_flatMap,List.all_filterMap]
  apply List.all_congr rfl
  intro a
  apply List.all_congr rfl
  intro b
  cases read m a b <;> rfl
def rackWalk (R : Rack) (L : PriceLedger) (saved : SearchPosition → Bool) :
    Nat → Nat → List Edge → List (Fin 8) → Int → Fin 8 → Nat → Nat → Bool
  | 0,_,_,todo,spent,_,_,_ => decide (spent+L.rawTail todo≤target)
  | fuel+1,m,pre,todo,spent,u,key,weight =>
    if spent+L.rawTail todo≤target then true else
      if saved ⟨fuel+1,m,pre,todo,spent⟩ then true else
        let rest := todo.erase u
        let allowance := target-L.rawTail rest
        if u∈todo ∧ 0<m then
          scanCodes (allowance-spent) (fun a => forSteps L.count m a.term fun f =>
            let e := f.edge u
            let p := pre++[e]
            let child := nextKey key weight e
            match quote L p child with
            | none => false
            | some (z,v) => if z≤allowance then true else
                rackWalk R L saved fuel f.count p rest z v child (2048*weight)) u R.width (R.code u)
        else false


theorem rackWalk_eq (R : Rack) (L : PriceLedger) (data : Array Nat) (valid : R.valid L data=true)
    (saved : SearchPosition → Bool) (fuel m : Nat) (pre : List Edge) (todo : List (Fin 8))
    (spent : Int) (u : Fin 8) (key weight : Nat) :
    rackWalk R L saved fuel m pre todo spent u key weight=walk L data saved fuel m pre todo spent u key weight := by
  induction fuel generalizing m pre todo spent u key weight with
  | zero => rfl
  | succ fuel ih =>
    simp only [rackWalk,walk,scanCodes_eq,R.agrees L data valid,forSteps_eq]
    by_cases low : spent+L.rawTail todo≤target
    · simp only [low,if_true]
    rw [if_neg low,if_neg low]
    by_cases kept : saved ⟨fuel+1,m,pre,todo,spent⟩=true
    · simp only [kept,if_true]
    rw [if_neg kept,if_neg kept]
    by_cases ok : u∈todo ∧ 0<m
    · rw [if_pos ok,if_pos ok]
      apply congrArg (fun t => scan _ t _)
      funext a
      apply List.all_congr rfl
      intro f
      cases ch : quote L (pre++[f.edge u]) (nextKey key weight (f.edge u)) with
      | none => rfl
      | some h => rcases h with ⟨z,v⟩;simp only [ih]
    · simp only [ok,if_false]

def Rack.testPosition (R : Rack) (L : PriceLedger) (s : SearchPosition) (saved : SearchPosition → Bool) :=
  rackWalk R L saved s.fuel s.count s.edges s.remaining s.spent (L.rawNext s.edges) (tag s.edges) (2048^s.edges.length)

theorem fromRack (R : Rack) (L : PriceLedger) (data : Array Nat) (valid : R.valid L data=true) (s : SearchPosition)
    (ok : R.testPosition L s (fun _ => false)=true) : s.Tested L data := by
  apply certified L data s
  unfold Rack.testPosition at ok
  rw [rackWalk_eq R L data valid] at ok
  exact ok

theorem fromSavedRack {L : PriceLedger} {data : Array Nat} (R : Rack) (valid : R.valid L data=true)
    (known : Saved L data) (s : SearchPosition) (ok : R.testPosition L s known.test=true) : s.Tested L data := by
  apply withSaved known s
  unfold Rack.testPosition at ok
  rw [rackWalk_eq R L data valid] at ok
  exact ok

end Levine.BookPair.PriceSearch.ProgramReplay
