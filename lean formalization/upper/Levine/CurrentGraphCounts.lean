import Levine.PhysicalRemainder
import Levine.MarkedCensusThree
import Levine.RankFourMarkedData.All
import Levine.CertifiedCensusCounts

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

private def candidates (r k : ℕ) :=
  CertifiedCensus.afterReceipts r k &&
    !(r == 4 && RankFourMarked.selected k) && !MiddleRankIndex.selected r k

/-- Count just the checks with a verified table. The full predicate can
exclude more rows when a two-normal price passes. -/
private theorem receipt_bound (r : ℕ) (lo : 4 ≤ r) (hi : r ≤ 6) :
    count r ≤ ((List.range (Archive.count r)).filter (candidates r)).length := by
  let xs := List.range (Archive.count r)
  have keep {k : ℕ} (hk : k < Archive.count r) (h : remaining r k = true) :
      candidates r k = true := by
    obtain ⟨old, rest⟩ := Bool.and_eq_true_iff.mp h
    obtain ⟨prior, unmarked⟩ := Bool.and_eq_true_iff.mp old
    have retained := CertifiedCensus.remaining_implies_afterReceipts prior
    have marked : (r == 4 && RankFourMarked.selected k) = false := by
      by_cases four : r = 4
      · subst r
        have checked := RankFourMarked.markedAll k (Nat.zero_le _) hk
        simpa [MarkedCensus.marked, MarkedCensus.choice, checked] using unmarked
      · simp [four]
    have missed : MiddleRankIndex.selected r k = false := by
      simp only [discharged, if_neg (show r ≠ 7 by omega),
        if_neg (show r ≠ 3 by omega), Bool.not_eq_true', Bool.or_eq_false_iff] at rest
      exact rest.1
    simp [candidates, retained, marked, missed]
  have eq : (xs.filter (candidates r)).filter (remaining r) = xs.filter (remaining r) := by
    rw [List.filter_filter]
    apply List.filter_congr
    intro k hk
    cases h : remaining r k with
    | false => rfl
    | true => simp [keep (List.mem_range.mp hk) h]
  change (xs.filter (remaining r)).length ≤ (xs.filter (candidates r)).length
  rw [← eq]
  exact List.length_filter_le ..

theorem four_count_le : count 4 ≤ 4143 :=
  (receipt_bound 4 (by decide) (by decide)).trans (by decide +kernel)

theorem five_count_le : count 5 ≤ 2510 :=
  (receipt_bound 5 (by decide) (by decide)).trans (by decide +kernel)

theorem six_count_le : count 6 ≤ 298 :=
  (receipt_bound 6 (by decide) (by decide)).trans (by decide +kernel)

theorem seven_rows : (List.range (Archive.count 7)).filter (remaining 7) = [0,2] := by
  decide +kernel

theorem seven_count : count 7 = 2 := congrArg List.length seven_rows

end Levine.PhysicalRemainder
