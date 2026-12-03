import Levine.MarkedCensusThree
import Levine.ExactIncidenceCounts
import Levine.RankFourMarkedData.All

/-! The count uses the same Boolean predicate that occurs in the
remaining physical graph hypothesis. -/
namespace Levine.MarkedCensus

open SpaceCensus
open private priceTest from Levine.RankThreeSingleTest
open private tested from Levine.RankThreeSingleCharts
open private all_rows from Levine.RankFourMarkedData.All

private def selected (r k : ℕ) := CertifiedCensus.selectedRemaining r k && !choice r k

private theorem marked_eq (r : ℕ) (k : Fin (Archive.count r)) : marked r k.val = choice r k.val := by
  by_cases h3 : r = 3
  · subst r
    simp [marked, tested k.val (Nat.zero_le _) k.isLt]
  by_cases h4 : r = 4
  · subst r
    simp [marked, all_rows k.val (Nat.zero_le _) k.isLt]
  simp [marked, choice, h3, h4]

set_option maxRecDepth 65536 in
set_option maxHeartbeats 0 in
private theorem table : [4,5,6].map (fun r =>
    ((List.range (Archive.count r)).filter (selected r)).length) =
    [3349,2523,315] := by decide +kernel

/-- Numbers of remaining quotient representatives in dimensions three
through six, after checking all three incidence and pricing tests. -/
theorem middle_counts : [3,4,5,6].map (fun r =>
    ((List.range (Archive.count r)).filter (remaining r)).length) =
    [1218,3349,2523,315] := by
  have same (r : ℕ) : (List.range (Archive.count r)).filter (remaining r) =
      (List.range (Archive.count r)).filter (selected r) := by
    apply List.filter_congr
    intro k hk
    have h := CertifiedCensus.remaining_eq_selected r ⟨k, List.mem_range.mp hk⟩
    simp only [remaining, selected, h, marked_eq r ⟨k, List.mem_range.mp hk⟩]
  have tail : [4,5,6].map (fun r =>
      ((List.range (Archive.count r)).filter (remaining r)).length) = [3349,2523,315] := by
    simpa only [same] using table
  exact congrArg₂ List.cons three_count tail

end Levine.MarkedCensus
