import Levine.RankThreeLowCharts.Chart435SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart435
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile8_0 : Holds moveAndRange 69978 70010 :=
  @SpaceCensus.CensusTable.tile moveAndRange 69978 32 (by kernel_check_true)

private theorem tile8_1 : Holds moveAndRange 70010 70042 :=
  @SpaceCensus.CensusTable.tile moveAndRange 70010 32 (by kernel_check_true)

theorem movesRange8 : Holds moveAndRange 69978 70042 :=
  (SpaceCensus.CensusTable.join tile8_0 tile8_1)

private theorem tile9_0 : Holds moveAndRange 70042 70074 :=
  @SpaceCensus.CensusTable.tile moveAndRange 70042 32 (by kernel_check_true)

private theorem tile9_1 : Holds moveAndRange 70074 70106 :=
  @SpaceCensus.CensusTable.tile moveAndRange 70074 32 (by kernel_check_true)

theorem movesRange9 : Holds moveAndRange 70042 70106 :=
  (SpaceCensus.CensusTable.join tile9_0 tile9_1)

private theorem tile10_0 : Holds moveAndRange 70106 70138 :=
  @SpaceCensus.CensusTable.tile moveAndRange 70106 32 (by kernel_check_true)

private theorem tile10_1 : Holds moveAndRange 70138 70170 :=
  @SpaceCensus.CensusTable.tile moveAndRange 70138 32 (by kernel_check_true)

theorem movesRange10 : Holds moveAndRange 70106 70170 :=
  (SpaceCensus.CensusTable.join tile10_0 tile10_1)

private theorem tile11_0 : Holds moveAndRange 70170 70202 :=
  @SpaceCensus.CensusTable.tile moveAndRange 70170 32 (by kernel_check_true)

private theorem tile11_1 : Holds moveAndRange 70202 70234 :=
  @SpaceCensus.CensusTable.tile moveAndRange 70202 32 (by kernel_check_true)

theorem movesRange11 : Holds moveAndRange 70170 70234 :=
  (SpaceCensus.CensusTable.join tile11_0 tile11_1)

end Levine.RankThreeLowCharts.Chart435
