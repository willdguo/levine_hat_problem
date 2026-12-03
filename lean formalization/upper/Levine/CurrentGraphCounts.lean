import Levine.PhysicalRemainder
import Levine.MarkedCensusThree
import Levine.MarkedCensusFour

/-! Counts and upper counts for the exact graph predicate in the
current measurable upper-bound theorem. -/
namespace Levine.PhysicalRemainder
open SpaceCensus
set_option maxRecDepth 65536
set_option maxHeartbeats 0

def count (r : ℕ) := ((List.range (Archive.count r)).filter (remaining r)).length

theorem three_count : count 3 = 1218 := by
  have eq : remaining 3 = MarkedCensus.remaining 3 := by
    funext k
    change (MarkedCensus.remaining 3 k && !false) = _
    simp
  rw [count, eq, MarkedCensus.three_count]

theorem four_count_le : count 4 ≤ 4609 := (count_le 4).trans MarkedCensus.four_count_le

private theorem receipt_bound (r : ℕ) :
    count r ≤ ((List.range (Archive.count r)).filter (CertifiedCensus.afterReceipts r)).length := by
  let xs := List.range (Archive.count r)
  have keep {k : ℕ} (h : remaining r k = true) : CertifiedCensus.afterReceipts r k = true :=
    CertifiedCensus.remaining_implies_afterReceipts (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp h).1).1
  have eq : (xs.filter (CertifiedCensus.afterReceipts r)).filter (remaining r) = xs.filter (remaining r) := by
    rw [List.filter_filter]
    apply List.filter_congr
    intro k _
    cases h : remaining r k with
    | false => rfl
    | true => simp [keep h]
  change (xs.filter (remaining r)).length ≤ (xs.filter (CertifiedCensus.afterReceipts r)).length
  rw [← eq]
  exact List.length_filter_le ..

theorem five_count_le : count 5 ≤ 2523 := by
  have equal := congrArg (fun xs : List ℕ => xs[2]?.getD 0) CertifiedCensus.counts_after_receipts
  change ((List.range (Archive.count 5)).filter (CertifiedCensus.afterReceipts 5)).length = 2523 at equal
  exact (receipt_bound 5).trans_eq equal

theorem six_count_le : count 6 ≤ 315 := by
  have equal := congrArg (fun xs : List ℕ => xs[3]?.getD 0) CertifiedCensus.counts_after_receipts
  change ((List.range (Archive.count 6)).filter (CertifiedCensus.afterReceipts 6)).length = 315 at equal
  exact (receipt_bound 6).trans_eq equal

theorem seven_rows : (List.range (Archive.count 7)).filter (remaining 7) = [0,2,4,13,15,16] := by
  decide +kernel

theorem seven_count : count 7 = 6 := congrArg List.length seven_rows

end Levine.PhysicalRemainder
