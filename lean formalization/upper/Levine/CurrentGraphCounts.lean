import Levine.PhysicalRemainder
import Levine.MarkedCensusThree
import Levine.RankFourMarkedData.All
import Levine.CertifiedCensusCounts
import Levine.WeightedStarData.Complete
import Levine.RankFourDoubleMarkedData.Complete
import Levine.RankFiveDoubleMarkedData.Rows0
import Levine.RankFiveDoubleMarkedData.Rows15
import Levine.RankFiveDoubleMarkedData.Rows30
import Levine.RankFiveDoubleMarkedData.Rows45
import Levine.RankFiveDoubleMarkedData.Rows60
import Levine.RankFiveDoubleMarkedData.Rows75
import Levine.RankFiveDoubleMarkedData.Rows90
import Levine.RankFiveDoubleMarkedData.Rows105
import Levine.RankFiveDoubleMarkedData.Rows120

/-! Counts and upper counts for the exact graph predicate in the
current measurable upper-bound theorem. -/
namespace Levine.PhysicalRemainder
open SpaceCensus
set_option maxRecDepth 65536
set_option maxHeartbeats 0

def count (r : ℕ) := ((List.range (Archive.count r)).filter (remaining r)).length

theorem three_count : count 3 = 903 := RankThreeVerified.count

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

theorem four_count : count 4 = 2641 := exact_count four four_eq (by decide +kernel)
theorem four_count_le : count 4 ≤ 2641 := four_count.le

theorem six_count : count 6 = 283 := exact_count six six_eq (by decide +kernel)
theorem six_count_le : count 6 ≤ 283 := six_count.le

private theorem five_verified : CensusTable.Holds RankFiveDoubleMarked.accept 0 2742 :=
  (CensusTable.join (CensusTable.join (CensusTable.join RankFiveDoubleMarked.rows0 RankFiveDoubleMarked.rows15) (CensusTable.join RankFiveDoubleMarked.rows30 RankFiveDoubleMarked.rows45)) (CensusTable.join (CensusTable.join RankFiveDoubleMarked.rows60 RankFiveDoubleMarked.rows75) (CensusTable.join RankFiveDoubleMarked.rows90 (CensusTable.join RankFiveDoubleMarked.rows105 RankFiveDoubleMarked.rows120))))

def five (k : ℕ) :=
  PhysicalCuts.remaining 5 k && !MiddleRankIndex.selected 5 k &&
    !(decide (k < 2742) && RankFiveDoubleMarked.selected k)

theorem five_count_le : count 5 ≤ 2272 := by
  let xs := List.range (Archive.count 5)
  have keep {k : ℕ} (h : remaining 5 k = true) :
      five k = true := by
    simp [remaining, MarkedCensus.remaining, MarkedCensus.marked, MarkedCensus.choice,
      CertifiedCensus.remaining, IncidenceCensus.remaining, IncidenceCensus.shortCut,
      IncidenceCensus.weightedStar, discharged, twoNormals] at h
    have dm : k < 2742 → RankFiveDoubleMarked.selected k = true → False := by
      intro lt sel
      have quick := RankFiveDoubleMarked.quick_of_accept
        (five_verified k (Nat.zero_le _) lt) sel
      simp [sel, quick] at h
    simp only [five, Bool.and_eq_true, Bool.not_eq_true', Bool.and_eq_false_iff]
    refine ⟨⟨h.1, h.2.1⟩, ?_⟩
    by_cases b : k < 2742
    · exact Or.inr (Bool.eq_false_iff.mpr (dm b))
    · exact Or.inl (by simp [b])
  have eq : (xs.filter five).filter (remaining 5) = xs.filter (remaining 5) := by
    rw [List.filter_filter]
    apply List.filter_congr
    intro k hk
    cases h : remaining 5 k with
    | false => rfl
    | true => simp [keep h]
  change (xs.filter (remaining 5)).length ≤ _
  rw [← eq]
  exact (List.length_filter_le ..).trans (by decide +kernel)

theorem seven_rows : (List.range (Archive.count 7)).filter (remaining 7) = [] := by
  decide +kernel

theorem seven_count : count 7 = 0 := congrArg List.length seven_rows

end Levine.PhysicalRemainder
