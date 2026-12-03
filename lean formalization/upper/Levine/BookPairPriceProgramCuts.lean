import Levine.BookPairPriceProgram

/-! Large search trees can be verified a subtree at a time. A saved
subtree records its entire initial state. The enclosing search uses
it only when the remaining depth, named hats, prefix, remaining
slots and amount already spent all agree. -/

namespace Levine.BookPair.PriceSearch

open Program

structure SearchPosition where
  fuel : Nat
  count : Nat
  edges : List Edge
  remaining : List (Fin 8)
  spent : Int
  deriving DecidableEq, BEq

abbrev SearchPosition.Tested (s : SearchPosition) (L : PriceLedger) (data : Array Nat) : Prop :=
  L.rawCheck data s.fuel s.count s.edges s.remaining s.spent=true

def PriceLedger.checkWith (L : PriceLedger) (data : Array Nat) (saved : SearchPosition → Bool) :
    Nat → Nat → List Edge → List (Fin 8) → Int → Bool
  | 0,_,_,todo,spent => decide (spent+L.rawTail todo≤target)
  | fuel+1,m,pre,todo,spent =>
    if spent+L.rawTail todo≤target then true else
      if saved ⟨fuel+1,m,pre,todo,spent⟩ then true else
        let u := L.rawNext pre
        let rest := todo.erase u
        if u∈todo ∧ 0<m then
          scan (target-L.rawTail rest-spent) (fun a => (expansions L.count m a.term).all fun f =>
            let p := pre++[f.edge u]
            match L.rawCost p with
            | none => false
            | some z => L.checkWith data saved fuel f.count p rest z) (L.rawOrder data u)
        else false

private theorem scan_mono (limit : Int) (p q : Rank → Bool) (implies : ∀ r,p r=true → q r=true)
    (rows : List Rank) (checked : scan limit p rows=true) : scan limit q rows=true := by
  induction rows with
  | nil => rfl
  | cons a rows ih =>
    by_cases h : a.fee≤limit
    · simp only [scan,h,if_true]
    · simp only [scan,h,if_false,Bool.and_eq_true_iff] at checked ⊢
      exact ⟨implies a checked.1,ih checked.2⟩

theorem PriceLedger.checkWith_sound (L : PriceLedger) (data : Array Nat) (saved : SearchPosition → Bool)
    (valid : ∀ s,saved s=true → s.Tested L data)
    (fuel m : Nat) (pre : List Edge) (todo : List (Fin 8)) (spent : Int)
    (ok : L.checkWith data saved fuel m pre todo spent=true) :
    L.rawCheck data fuel m pre todo spent=true := by
  induction fuel generalizing m pre todo spent with
  | zero => exact ok
  | succ fuel ih =>
    by_cases cheap : spent+L.rawTail todo≤target
    · simp only [rawCheck,cheap,if_true]
    simp only [checkWith,cheap,if_false] at ok
    by_cases used : saved ⟨fuel+1,m,pre,todo,spent⟩=true
    · exact valid _ used
    rw [if_neg used] at ok
    simp only [rawCheck,cheap,if_false]
    by_cases chosen : L.rawNext pre∈todo ∧ 0<m
    · rw [if_pos chosen] at ok ⊢
      refine scan_mono _ _ _ ?_ _ ok
      intro a accepted
      apply List.all_eq_true.mpr
      intro f hf
      have one := List.all_eq_true.mp accepted f hf
      cases cap : L.rawCost (pre++[f.edge (L.rawNext pre)]) with
      | none => simp only [cap,Bool.false_eq_true] at one
      | some z => exact ih _ _ _ z (by simpa only [cap] using one)
    · simp only [chosen,if_false,Bool.false_eq_true] at ok

/-- Every position named by this list already has a proof for this ledger. -/
structure Saved (L : PriceLedger) (data : Array Nat) where
  positions : List SearchPosition
  correct : ∀ s,s∈positions → s.Tested L data

def Saved.empty (L : PriceLedger) (data : Array Nat) : Saved L data :=
  ⟨[],fun _ member => (List.not_mem_nil member).elim⟩

def Saved.insert {L : PriceLedger} {data : Array Nat} (s : SearchPosition) (proof : s.Tested L data)
    (other : Saved L data) : Saved L data := by
  refine ⟨s::other.positions,?_⟩
  intro t member
  rcases List.mem_cons.mp member with same|rest
  · exact same ▸ proof
  · exact other.correct t rest

def Saved.test {L : PriceLedger} {data : Array Nat} (known : Saved L data) (s : SearchPosition) : Bool :=
  known.positions.any fun t => decide (s=t)

theorem Saved.completes {L : PriceLedger} {data : Array Nat} (known : Saved L data) (s : SearchPosition)
    (checked : L.checkWith data known.test s.fuel s.count s.edges s.remaining s.spent=true) :
    s.Tested L data :=
  L.checkWith_sound data known.test (fun t h => by
    obtain ⟨v,member,same⟩ := List.any_eq_true.mp h
    exact (of_decide_eq_true same) ▸ known.correct v member) _ _ _ _ _ checked

def PriceLedger.rootHeader (L : PriceLedger) (data : Array Nat) : Bool :=
  L.rawRanksValid data && L.rawSingles &&
    (List.finRange 8).all (fun u => (List.finRange 8).all (L.rawTestPair data u)) && L.rawTails

def PriceLedger.rootPosition (L : PriceLedger) : SearchPosition := ⟨8,L.count,[],List.finRange 8,0⟩

theorem PriceLedger.certificate_from_root (L : PriceLedger) (data : Array Nat)
    (header : L.rootHeader data=true) (root : L.rootPosition.Tested L data) : L.Certificate := by
  simp only [rootHeader,Bool.and_eq_true_iff] at header
  refine Or.inr ⟨data,?_⟩
  apply Bool.and_eq_true_iff.mpr
  refine ⟨header.1.1.1,Bool.or_eq_true_iff.mpr (Or.inr ?_)⟩
  simp only [Bool.and_eq_true_iff]
  exact ⟨⟨⟨header.1.1.2,header.1.2⟩,header.2⟩,root⟩

end Levine.BookPair.PriceSearch
