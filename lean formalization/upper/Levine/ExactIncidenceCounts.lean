import Levine.CertifiedCensusFilters
import Levine.SmallCutTests
import Levine.WeightedStarTests

/-! Once every selected row has passed its numerical test, membership in
the census can be counted using the two lists of selected rows. The
equality below counts precisely the rows in the graph hypothesis. -/
namespace Levine.CertifiedCensus

open SpaceCensus

private def short (r k : ℕ) := (r == 4 || r == 6) && SmallCutTests.selected r k
private def star (r k : ℕ) := (r == 3 || r == 4) && WeightedStarData.selected r k

private theorem short_eq (r : ℕ) (k : Fin (Archive.count r)) :
    IncidenceCensus.shortCut r k.val = short r k.val := by
  by_cases mode : r = 4 ∨ r = 6
  · rcases mode with rfl | rfl
    · simp [IncidenceCensus.shortCut, short, SmallCutTests.rows4 k.val (Nat.zero_le _) k.isLt]
    · simp [IncidenceCensus.shortCut, short, SmallCutTests.rows6 k.val (Nat.zero_le _) k.isLt]
  · have h4 : r ≠ 4 := fun e => mode (Or.inl e)
    have h6 : r ≠ 6 := fun e => mode (Or.inr e)
    simp [IncidenceCensus.shortCut, short, h4, h6]

private theorem star_eq (r : ℕ) (k : Fin (Archive.count r)) :
    IncidenceCensus.weightedStar r k.val = star r k.val := by
  by_cases mode : r = 3 ∨ r = 4
  · rcases mode with rfl | rfl
    · simp [IncidenceCensus.weightedStar, star, WeightedStarTests.rows3 k.val (Nat.zero_le _) k.isLt]
    · simp [IncidenceCensus.weightedStar, star, WeightedStarTests.rows4 k.val (Nat.zero_le _) k.isLt]
  · have h3 : r ≠ 3 := fun e => mode (Or.inl e)
    have h4 : r ≠ 4 := fun e => mode (Or.inr e)
    simp [IncidenceCensus.weightedStar, star, h3, h4]

def selectedRemaining (r k : ℕ) := beforeIncidence r k && !short r k && !star r k

theorem remaining_eq_selected (r : ℕ) (k : Fin (Archive.count r)) :
    remaining r k.val = selectedRemaining r k.val := by
  simp only [remaining, selectedRemaining, beforeIncidence, IncidenceCensus.remaining,
    short_eq r k, star_eq r k, Bool.and_assoc, Bool.and_left_comm, Bool.and_comm]

set_option maxRecDepth 65536 in
set_option maxHeartbeats 0 in
private theorem table : [3,4,5,6].map (fun r =>
    ((List.range (Archive.count r)).filter (selectedRemaining r)).length) =
    [1331,3762,2523,315] := by decide +kernel

/-- The exact numbers of surviving representatives in dimensions three
through six, after applying all short-cut and weighted degree tests. -/
theorem middle_counts : [3,4,5,6].map (fun r =>
    ((List.range (Archive.count r)).filter (remaining r)).length) =
    [1331,3762,2523,315] := by
  have same (r : ℕ) : (List.range (Archive.count r)).filter (remaining r) =
      (List.range (Archive.count r)).filter (selectedRemaining r) :=
    List.filter_congr (fun k hk => remaining_eq_selected r ⟨k, List.mem_range.mp hk⟩)
  simpa only [same] using table

end Levine.CertifiedCensus
