import Levine.LocalDoublePruned
import Levine.LocalDoubleMinors

/-! Rows of one rank with a common mass lower bound have the same
admissible dimensions. Check their numerical certificates together.
The same theorem then applies to every index in that list. -/
namespace Levine.LocalDoubleCut.Fast

open SpaceCensus

structure Entry (r : ℕ) where
  key : ℕ
  cert : Receipt r
  path : Routing
  early : List ℕ

def accepts {r : ℕ} (L : ℕ) (e : Entry r) :=
  decide (e.key < Archive.count r) && precheck L e.key e.cert &&
    (List.finRange 67).all (trimmed L e.cert e.path e.early)

theorem checked_in_list {r L : ℕ} {g : Geometry r}
    (agree : Agrees g) (ranks : CensusTable.Holds (Archive.rankTest r) 0 (Archive.count r))
    (fits : (2^(r+4) : ℕ)*(4096:ℤ) < SevenProduct.Packed.marker)
    (bound : conditions r L = true)
    (words : CensusTable.Holds MarkedCutTable.verifiedTest 0 32768)
    (xs : List (Entry r)) (ok : xs.all (accepts L) = true)
    (i : ℕ) (inside : i < xs.length) :
    PhysicalChartRanks.Checked (Archive.basis r xs[i].key) := by
  have h := List.all_eq_true.mp ok xs[i] (List.getElem_mem inside)
  simp only [accepts, Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨⟨small, valid⟩, rows⟩ := h
  apply checked_of_trimmed agree (ranks _ (Nat.zero_le _) small) fits bound words
    xs[i].cert xs[i].path xs[i].early (data_of_precheck _ valid)
  intro a
  exact List.all_eq_true.mp rows a (List.mem_finRange _)

end Levine.LocalDoubleCut.Fast
