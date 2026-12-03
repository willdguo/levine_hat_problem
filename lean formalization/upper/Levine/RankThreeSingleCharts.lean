import Levine.RankThreeSingleChecks.Range0
import Levine.RankThreeSingleChecks.Range256
import Levine.RankThreeSingleChecks.Range512
import Levine.RankThreeSingleChecks.Range768
import Levine.RankThreeSingleChecks.Range1024
import Levine.RankThreeSingleChecks.Range1280
import Levine.MarkedCutTests

namespace Levine.RankThreeMasks
open SpaceCensus PhysicalChartRanks SpaceCensus.CensusTable
open private priceTest from Levine.RankThreeSingleTest
open private packedChoices from Levine.RankThreeSingleMarks

private theorem tested : Holds priceTest 0 (Archive.count 3) := (join (join range0 (join range256 range512)) (join range768 (join range1024 range1280)))

/-- All ambient selectors on each of these 166 quotient representatives
are covered by the marked-edge estimates. -/
theorem checked (k : Fin (Archive.count 3)) (used : choice k.val≠0) : Checked (Archive.basis 3 k.val) :=
  fun i j distinct odd image f high => checked_row k used MarkedCutTable.all_words (tested k.val (Nat.zero_le _) k.isLt) i j distinct odd image f high

private theorem choices_in_order : (List.range (Archive.count 3)).map choice = packedChoices.toList := by
  have size : packedChoices.size = Archive.count 3 := by decide +kernel
  apply List.ext_getElem
  · simpa only [List.length_map, List.length_range, Array.length_toList] using size.symm
  · intro k _ hk
    have small : k < packedChoices.size := by simpa only [Array.length_toList] using hk
    simp only [List.getElem_map, List.getElem_range, choice,
      Array.getElem?_eq_getElem small, Option.getD_some, Array.getElem_toList]

private theorem table_count : (packedChoices.toList.filter (· != 0)).length = 166 := by decide +kernel

theorem count : ((List.range (Archive.count 3)).filter fun k => choice k != 0).length = 166 := by
  have h := congrArg (fun xs : List ℕ => (xs.filter (· != 0)).length) choices_in_order
  simpa only [List.filter_map, Function.comp_def, List.length_map, table_count] using h

end Levine.RankThreeMasks
