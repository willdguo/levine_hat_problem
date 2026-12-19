import Levine.BookPairDiagramSymmetry
import Levine.BookPairPriceProgramSound
import Levine.BookPairPriceSlotChecks

/-! To solve a node it is sufficient to solve the children whose
single-edge allowance is too large. A child may use an entirely
different price partition after a symmetry has moved its prefix. -/
namespace Levine.BookPair.PriceSearch.Symmetry
open FiniteGame SevenProduct Books.EdgeSearch
open private ranks_read pair_read singles_read tails_read from Levine.BookPairPriceProgramSound
open scoped BigOperators Classical
set_option maxHeartbeats 1400000

structure Header (D : Diagram) (T : Table) : Prop where
  rows : T.Rows D
  singles : T.singles D = true
  pairs : T.pairs D = true
  tails : T.tails = true

theorem header_of_search (L : PriceLedger) (D : Diagram) (same : D.last = L.last)
    (data : Array ℕ) (ok : L.searchHeader data = true)
    (scores : ∀ i, Supported D (L.ticket i).terms (L.ticket i).price (L.ticket i).ceiling) :
    Header D L.table := by
  obtain ⟨last,axis,left,right⟩ := D
  change last = L.last at same
  subst last
  obtain ⟨first,tails⟩ := Bool.and_eq_true_iff.mp ok
  obtain ⟨checks,pairs⟩ := Bool.and_eq_true_iff.mp first
  obtain ⟨ranks,singles⟩ := L.slotChecks_sound data checks
  refine ⟨L.rows _ scores,singles_read L singles,?_,tails_read L tails⟩
  have valid := L.priority_valid data (ranks_read L data ranks)
  apply List.all_eq_true.mpr
  intro u hu
  apply List.all_eq_true.mpr
  intro v hv
  exact (L.priority data).pair_sound valid u v
    (pair_read L data u v (List.all_eq_true.mp (List.all_eq_true.mp pairs u hu) v hv))

variable {D : Diagram} {T : Table} {m : ℕ} {pre : List PrefixEdge}
  {todo : List Square} {spent : ℤ}

/-- The empty prefix costs zero. Every other prefix supplies its own
price proof independently of how any other node was reached. -/
def Financed (D : Diagram) (pre : List PrefixEdge) (spent : ℤ) : Prop :=
  (pre = [] ∧ spent = 0) ∨ ∃ p, Supported D pre p spent

theorem Financed.pays (paid : Financed D pre spent)
    {n : ℕ} {c : Fin D.count ↪ Fin n} {e : Fin m ↪ Fin n} {ed : Square → Fin n × Fin n}
    (loc : Located c e ed pre) : Pays D c ed (pre.map PrefixEdge.slot) spent := by
  rcases paid with ⟨rfl,rfl⟩ | ⟨p,hp⟩
  · exact pays_empty c ed
  · obtain ⟨a,slots,cost⟩ := offer_of_supported loc hp
    exact cost ▸ slots ▸ pays_one a

theorem close (header : Header D T) (paid : Financed D pre spent)
    (sub : todo.Sublist (List.finRange 8))
    (slots : (pre.map PrefixEdge.slot ++ todo).Perm (List.finRange 8))
    (cheap : spent + T.tail todo ≤ target) : Solved D m pre := by
  intro n c e ed different loc
  have suffix := T.tail_bound header.rows header.singles header.pairs header.tails c ed different sub
  exact ((((paid.pays loc).append suffix).mono cheap).perm slots).partition

theorem step (header : Header D T) (paid : Financed D pre spent)
    (sub : todo.Sublist (List.finRange 8))
    (slots : (pre.map PrefixEdge.slot ++ todo).Perm (List.finRange 8))
    (u : Square) (present : u ∈ todo) (pos : 0 < m)
    (children : ∀ f ∈ nonloops m pos,
      within spent (T.cost [singleName D.count (record u f)]) (target - T.tail (todo.erase u)) ≠ true →
        Solved D f.count (pre ++ [record u f])) :
    Solved D m pre := by
  intro n c e ed different loc
  obtain ⟨f,hf,e',actual⟩ := place_next loc pos u (different u)
  by_cases fast : within spent (T.cost [singleName D.count (record u f)]) (target - T.tail (todo.erase u)) = true
  · obtain ⟨h,hit,cheap⟩ := within_sound fast
    have used : record u f ∈ pre ++ [record u f] := List.mem_append_right pre (by simp)
    obtain ⟨k,z,names⟩ := single_located (Nat.zero_lt_succ D.last) actual used (different u)
    have one : Pays D c ed [u] h := T.offer header.rows names hit
    have suffix := T.tail_bound header.rows header.singles header.pairs header.tails c ed different
      (List.erase_sublist.trans sub : (todo.erase u).Sublist _)
    have all := (((paid.pays loc).append one).append suffix).mono
      (show spent + h + T.tail (todo.erase u) ≤ target by omega)
    have reorder : ((pre.map PrefixEdge.slot ++ [u]) ++ todo.erase u).Perm (List.finRange 8) := by
      rw [List.append_assoc, List.singleton_append]
      exact ((List.perm_cons_erase present).symm.append_left _).trans slots
    exact (all.perm reorder).partition
  · exact children f hf fast n c e' ed different actual

end Levine.BookPair.PriceSearch.Symmetry
