import Levine.PhysicalRemainder
import Levine.MarkedCensusThree
import Levine.RankFourMarkedData.All
import Levine.CertifiedCensusCounts
import Levine.WeightedStarData.Complete
import Levine.RankFourDoubleMarkedData.Complete
import Levine.RankFiveDoubleMarkedData.Complete

/-! Exact counts for the graph predicate in the current measurable upper-bound theorem. -/
namespace Levine.PhysicalRemainder
open SpaceCensus
set_option maxRecDepth 65536
set_option maxHeartbeats 0

def count (r : ℕ) := ((List.range (Archive.count r)).filter (remaining r)).length

theorem three_count : count 3 = 419 := RankThreeVerified.count

open private short4 short6 from Levine.IncidenceReceipts

/-- The decision table here has no deferred numerical checks. On each
selected row the corresponding arithmetic theorem replaces the original
test. This is also the predicate to use when generating the next proofs. -/
def four (k : ℕ) :=
  PhysicalCuts.remaining 4 k && !SmallCutTests.selected 4 k &&
    !WeightedStarData.selected 4 k && !RankFourMarked.selected k &&
    !(MiddleRankIndex.selected 4 k || RankFourDoubleMarked.selected k)

theorem four_eq (k : ℕ) (hk : k < Archive.count 4) :
    remaining 4 k = four k := by
  have dm : (RankFourDoubleMarked.selected k && RankFourDoubleMarked.quickTest k) =
      RankFourDoubleMarked.selected k := by
    cases h : RankFourDoubleMarked.selected k with
    | false => rfl
    | true =>
      rw [Bool.true_and]
      exact RankFourDoubleMarked.quick_of_accept (RankFourDoubleMarked.all k (Nat.zero_le _) hk) h
  simp [remaining, four, MarkedCensus.remaining, MarkedCensus.marked, MarkedCensus.choice,
    CertifiedCensus.remaining, IncidenceCensus.remaining, IncidenceCensus.shortCut,
    IncidenceCensus.weightedStar, discharged, twoNormals, dm, short4 k (Nat.zero_le _) hk,
    WeightedStarTests.four k (Nat.zero_le _) hk, RankFourMarked.markedAll k (Nat.zero_le _) hk]

def six (k : ℕ) :=
  PhysicalCuts.remaining 6 k && !SmallCutTests.selected 6 k && !MiddleRankIndex.selected 6 k

theorem six_eq (k : ℕ) (hk : k < Archive.count 6) :
    remaining 6 k = six k := by
  simp [remaining, six, MarkedCensus.remaining, MarkedCensus.marked, MarkedCensus.choice,
    CertifiedCensus.remaining, IncidenceCensus.remaining, IncidenceCensus.shortCut,
    IncidenceCensus.weightedStar, discharged, twoNormals, short6 k (Nat.zero_le _) hk]

private theorem exact_count {r n : ℕ} (test : ℕ → Bool)
    (eq : ∀ k, k < Archive.count r → remaining r k = test k)
    (h : ((List.range (Archive.count r)).filter test).length = n) : count r = n := by
  unfold count
  have same : (List.range (Archive.count r)).filter (remaining r) =
      (List.range (Archive.count r)).filter test :=
    List.filter_congr (fun k hk => eq k (List.mem_range.mp hk))
  rw [same]
  exact h

theorem four_count : count 4 = 1734 := exact_count four four_eq (by decide +kernel)
theorem four_count_le : count 4 ≤ 1734 := four_count.le

theorem six_count : count 6 = 263 := exact_count six six_eq (by decide +kernel)
theorem six_count_le : count 6 ≤ 263 := six_count.le

def five (k : ℕ) :=
  PhysicalCuts.remaining 5 k &&
    !(MiddleRankIndex.selected 5 k || RankFiveDoubleMarked.selected k)

theorem five_eq (k : ℕ) (hk : k < Archive.count 5) :
    remaining 5 k = five k := by
  have dm : (RankFiveDoubleMarked.selected k && RankFiveDoubleMarked.quickTest k) =
      RankFiveDoubleMarked.selected k := by
    cases h : RankFiveDoubleMarked.selected k with
    | false => rfl
    | true =>
      rw [Bool.true_and]
      exact RankFiveDoubleMarked.quick_of_accept (RankFiveDoubleMarked.all k (Nat.zero_le _) hk) h
  simp [remaining, five, MarkedCensus.remaining, MarkedCensus.marked, MarkedCensus.choice,
    CertifiedCensus.remaining, IncidenceCensus.remaining, IncidenceCensus.shortCut,
    IncidenceCensus.weightedStar, discharged, twoNormals, dm]

theorem five_count : count 5 = 1480 := exact_count five five_eq (by decide +kernel)
theorem five_count_le : count 5 ≤ 1480 := five_count.le

theorem seven_rows : (List.range (Archive.count 7)).filter (remaining 7) = [] := by
  decide +kernel

theorem seven_count : count 7 = 0 := congrArg List.length seven_rows

end Levine.PhysicalRemainder
