import Levine.RankThreeLowCharts.Chart53SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart53
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile8_0 : Holds moveAndRange 22155 22187 :=
  @SpaceCensus.CensusTable.tile moveAndRange 22155 32 (by kernel_check_true)

private theorem tile8_1 : Holds moveAndRange 22187 22219 :=
  @SpaceCensus.CensusTable.tile moveAndRange 22187 32 (by kernel_check_true)

theorem movesRange8 : Holds moveAndRange 22155 22219 :=
  (SpaceCensus.CensusTable.join tile8_0 tile8_1)

private theorem tile9_0 : Holds moveAndRange 22219 22251 :=
  @SpaceCensus.CensusTable.tile moveAndRange 22219 32 (by kernel_check_true)

private theorem tile9_1 : Holds moveAndRange 22251 22283 :=
  @SpaceCensus.CensusTable.tile moveAndRange 22251 32 (by kernel_check_true)

theorem movesRange9 : Holds moveAndRange 22219 22283 :=
  (SpaceCensus.CensusTable.join tile9_0 tile9_1)

private theorem tile10_0 : Holds moveAndRange 22283 22315 :=
  @SpaceCensus.CensusTable.tile moveAndRange 22283 32 (by kernel_check_true)

private theorem tile10_1 : Holds moveAndRange 22315 22347 :=
  @SpaceCensus.CensusTable.tile moveAndRange 22315 32 (by kernel_check_true)

theorem movesRange10 : Holds moveAndRange 22283 22347 :=
  (SpaceCensus.CensusTable.join tile10_0 tile10_1)

private theorem tile11_0 : Holds moveAndRange 22347 22379 :=
  @SpaceCensus.CensusTable.tile moveAndRange 22347 32 (by kernel_check_true)

private theorem tile11_1 : Holds moveAndRange 22379 22411 :=
  @SpaceCensus.CensusTable.tile moveAndRange 22379 32 (by kernel_check_true)

theorem movesRange11 : Holds moveAndRange 22347 22411 :=
  (SpaceCensus.CensusTable.join tile11_0 tile11_1)

end Levine.RankThreeLowCharts.Chart53
