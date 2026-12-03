import Levine.ExteriorCensusThree
import Levine.ExteriorCensusFour
import Levine.MarkedCensusCounts

/-! The two smaller ranks after applying all verified hyperplane exterior prices. -/
namespace Levine.ExteriorCensus

open SpaceCensus
set_option maxRecDepth 65536
set_option maxHeartbeats 0

theorem low_rank_counts :
    ((List.range (Archive.count 3)).filter (remaining 3)).length = 911 ∧
    ((List.range (Archive.count 4)).filter (remaining 4)).length ≤ 3091 :=
  ⟨three_count, four_count_le⟩

private theorem total_le_of_parts (n : ℕ → ℕ) (s : ℕ)
    (h3 : n 3 = 911) (h4 : n 4 ≤ 3091) (h5 : n 5 ≤ 2523)
    (h6 : n 6 = 315) (h7 : n 7 = s) :
    ([3,4,5,6,7].map n).sum ≤ 6840 + s := by
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, Nat.add_zero]
  omega

private theorem middle_tail (n : ℕ → ℕ) {a b c d : ℕ}
    (h : [3,4,5,6].map n = [a,b,c,d]) : n 5 = c ∧ n 6 = d := by
  constructor
  · simpa using congrArg (fun xs : List ℕ => xs[2]?.getD 0) h
  · simpa using congrArg (fun xs : List ℕ => xs[3]?.getD 0) h

/-- Upper count on all representatives in the exterior graph hypothesis. -/
theorem total_count_le :
    ([3,4,5,6,7].map (fun r => ((List.range (Archive.count r)).filter (remaining r)).length)).sum
      ≤ 6840 + CertifiedCensus.unresolvedSevenCount := by
  let size (r : ℕ) (p : ℕ → Bool) := ((List.range (Archive.count r)).filter p).length
  obtain ⟨m5, m6⟩ := middle_tail (fun r => size r (MarkedCensus.remaining r)) MarkedCensus.middle_counts
  have e5 : remaining 5 = PhysicalRemainder.remaining 5 := by
    funext k
    simp [remaining, paid]
  have e6 : remaining 6 = MarkedCensus.remaining 6 := by
    funext k
    simp [remaining, paid, PhysicalRemainder.remaining, PhysicalRemainder.twoNormals]
  have e7 : remaining 7 = MarkedCensus.remaining 7 := by
    funext k
    simp [remaining, paid, PhysicalRemainder.remaining, PhysicalRemainder.twoNormals]
  have n5 := (congrArg (size 5) e5).le.trans ((PhysicalRemainder.count_le 5).trans_eq m5)
  have n6 := (congrArg (size 6) e6).trans m6
  have n7 := (congrArg (size 7) e7).trans MarkedCensus.seven_count
  exact total_le_of_parts (fun r => size r (remaining r)) CertifiedCensus.unresolvedSevenCount
    three_count four_count_le n5 n6 n7

end Levine.ExteriorCensus
