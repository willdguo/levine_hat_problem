import Levine.BookPairPricePriority
import Levine.BookPairPriceImmediate

/-! Each slot records a permutation of its singleton tickets and
the inverse permutation. The certificate checks adjacent costs and
locates every endpoint class. The resulting order speeds up the
same exhaustive search. -/

namespace Levine.BookPair.PriceSearch

open SevenProduct Books.EdgeSearch

set_option maxRecDepth 8192
set_option maxHeartbeats 1500000

def PriceLedger.ranked (L : PriceLedger) (data : Array ℕ) (u : Square) (i : Fin L.singleWidth) : Ranked :=
  let r := L.rawRank data u i
  ⟨numericEdge r.term,r.fee⟩

def PriceLedger.priority (L : PriceLedger) (data : Array ℕ) : Priority :=
  ⟨fun u => List.ofFn (L.ranked data u)⟩

private def PriceLedger.inverseRank (L : PriceLedger) (data : Array ℕ) (t : PrefixEdge) : Fin L.singleWidth :=
  L.rawInverse data (encodeEdge t)

def PriceLedger.ranksValid (L : PriceLedger) (data : Array ℕ) : Bool :=
  (List.finRange 8).all fun u =>
    ((List.finRange (L.count*L.count+L.count)).all fun i =>
      decide ((L.ranked data u i.succ).fee≤(L.ranked data u i.castSucc).fee)) &&
    (nonloops L.count (Nat.zero_lt_succ L.last)).all (fun f =>
      let t := record u f
      let r := L.ranked data u (L.inverseRank data t)
      decide (r.term=t) && (L.table.cost [t]==some r.fee))

theorem PriceLedger.priority_valid (L : PriceLedger) (data : Array ℕ) (checked : L.ranksValid data=true) :
    (L.priority data).Valid L.table L.model := by
  constructor
  · intro u
    have valid := (Bool.and_eq_true_iff.mp (List.all_eq_true.mp checked u (List.mem_finRange u))).1
    have mono : Antitone (fun i : Fin L.singleWidth => (L.ranked data u i).fee) :=
      Fin.antitone_iff_succ_le.mpr (fun i => of_decide_eq_true (List.all_eq_true.mp valid i (List.mem_finRange i)))
    exact List.pairwise_ofFn.mpr (fun _ _ h => mono h.le)
  · intro u f hf
    have valid := (Bool.and_eq_true_iff.mp (List.all_eq_true.mp checked u (List.mem_finRange u))).2
    have fields := Bool.and_eq_true_iff.mp (List.all_eq_true.mp valid f hf)
    let i := L.inverseRank data (record u f)
    exact ⟨L.ranked data u i,List.mem_ofFn.mpr ⟨i,rfl⟩,of_decide_eq_true fields.1,beq_iff_eq.mp fields.2⟩

def Priority.direct (P : Priority) (T : Table) (D : Diagram) : Bool :=
  let all := List.finRange 8
  let bs := T.plan all
  decide ((bs.map T.blockCost).sum≤target) && T.singles D && decide ((bs.flatMap Block.slots).Perm all) &&
    bs.all (fun b => match b with | .single _ => true | .pair u v => P.pair T D u v)

def Priority.checked (P : Priority) (T : Table) (D : Diagram) : Bool :=
  P.direct T D || (T.singles D &&
    (List.finRange 8).all (fun u => (List.finRange 8).all (fun v => P.pair T D u v)) &&
    T.tails && P.check T D 8 D.count [] (List.finRange 8) 0)

theorem PriceLedger.accepted_of_order (L : PriceLedger) (data : Array ℕ) (ranks : L.ranksValid data=true)
    (checked : (L.priority data).checked L.table L.model=true) : L.accepted=true := by
  have V := L.priority_valid data ranks
  rw [Priority.checked,Bool.or_eq_true] at checked
  rw [PriceLedger.accepted,Bool.or_eq_true]
  rcases checked with direct|searched
  · left
    simp only [Priority.direct,Bool.and_eq_true] at direct
    simp only [Table.direct,Bool.and_eq_true]
    refine ⟨direct.1,List.all_eq_true.mpr ?_⟩
    intro b hb
    have h := List.all_eq_true.mp direct.2 b hb
    cases b with
    | single u => rfl
    | pair u v => exact (L.priority data).pair_sound V u v h
  · right
    simp only [Bool.and_eq_true] at searched
    simp only [PriceLedger.covered,Bool.and_eq_true]
    refine ⟨⟨⟨searched.1.1.1,?_⟩,searched.1.2⟩,
      (L.priority data).check_sound V 8 _ [] (List.finRange 8) 0 searched.2⟩
    apply List.all_eq_true.mpr
    intro u hu
    apply List.all_eq_true.mpr
    intro v hv
    exact (L.priority data).pair_sound V u v
      (List.all_eq_true.mp (List.all_eq_true.mp searched.1.1.2 u hu) v hv)

end Levine.BookPair.PriceSearch
