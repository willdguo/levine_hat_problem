import Levine.MarkedCensusPredicate
import Levine.RankThreeSingleCharts
import Levine.WeightedStarData.Checks3_0
import Levine.WeightedStarData.Checks3_192
import Levine.WeightedStarData.Range3_384
import Levine.WeightedStarData.Range3_1152

/-! The surviving rank-three representatives can be counted as soon as the
rank-three incidence and marked-edge certificates have been verified. -/
namespace Levine.MarkedCensus

open SpaceCensus SpaceCensus.CensusTable
open private tested choices_in_order from Levine.RankThreeSingleCharts
open private packedChoices from Levine.RankThreeSingleMarks

private theorem weightedThree : Holds (WeightedStarTests.test 3) 0 (Archive.count 3) :=
  join
    (join (join WeightedStarTests.segment3_0 WeightedStarTests.segment3_192)
      (join WeightedStarTests.segment3_384 WeightedStarTests.segment3_576))
    (join (join WeightedStarTests.segment3_768 WeightedStarTests.segment3_960)
      (join WeightedStarTests.segment3_1152 WeightedStarTests.segment3_1344))

private def selectedThree (k : ℕ) : Bool :=
  PhysicalCuts.remaining 3 k && !WeightedStarData.selected 3 k && !(RankThreeMasks.choice k != 0)

private theorem remaining_three (k : Fin (Archive.count 3)) :
    remaining 3 k.val = selectedThree k.val := by
  simp [remaining, CertifiedCensus.remaining, IncidenceCensus.remaining, IncidenceCensus.shortCut,
    IncidenceCensus.weightedStar, marked, choice, selectedThree,
    weightedThree k.val (Nat.zero_le _) k.isLt, tested k.val (Nat.zero_le _) k.isLt]

private def applies (entry : ℕ × ℕ) :=
  PhysicalCuts.remaining 3 entry.2 && !WeightedStarData.selected 3 entry.2 && !(entry.1 != 0)

set_option maxRecDepth 65536 in
set_option maxHeartbeats 0 in
private theorem table_count : (packedChoices.toList.zipIdx.filter applies).length = 1218 :=
  by decide +kernel

private theorem countSelectedThree :
    ((List.range (Archive.count 3)).filter selectedThree).length = 1218 := by
  have index : (List.range (Archive.count 3)).map (fun k => (RankThreeMasks.choice k, k)) =
      packedChoices.toList.zipIdx := by
    rw [← choices_in_order]
    apply List.ext_getElem
    · simp
    · intro k _ _
      simp only [List.getElem_map, List.getElem_range, List.getElem_zipIdx, Nat.zero_add]
  have h := congrArg (fun xs : List (ℕ × ℕ) => (xs.filter applies).length) index
  change ((List.range (Archive.count 3)).map (fun k => (RankThreeMasks.choice k, k)) |>.filter applies).length =
    (packedChoices.toList.zipIdx.filter applies).length at h
  rw [table_count] at h
  simpa only [List.filter_map, List.length_map, Function.comp_def, applies, selectedThree] using h

/-- Exactly 1,218 rank-three representatives occur in the remaining graph hypothesis. -/
theorem three_count : ((List.range (Archive.count 3)).filter (remaining 3)).length = 1218 := by
  have eq := List.filter_congr
    (l := List.range (Archive.count 3)) (p := remaining 3) (q := selectedThree)
    (fun k hk => remaining_three ⟨k, List.mem_range.mp hk⟩)
  simpa only [eq] using countSelectedThree

end Levine.MarkedCensus
