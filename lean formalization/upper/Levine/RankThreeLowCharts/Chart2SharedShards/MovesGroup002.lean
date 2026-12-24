import Levine.RankThreeLowCharts.Chart2SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart2
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile8_0 : Holds moveAndRange 6997 7029 :=
  @SpaceCensus.CensusTable.tile moveAndRange 6997 32 (by kernel_check_true)

private theorem tile8_1 : Holds moveAndRange 7029 7061 :=
  @SpaceCensus.CensusTable.tile moveAndRange 7029 32 (by kernel_check_true)

theorem movesRange8 : Holds moveAndRange 6997 7061 :=
  (SpaceCensus.CensusTable.join tile8_0 tile8_1)

private theorem tile9_0 : Holds moveAndRange 7061 7093 :=
  @SpaceCensus.CensusTable.tile moveAndRange 7061 32 (by kernel_check_true)

private theorem tile9_1 : Holds moveAndRange 7093 7125 :=
  @SpaceCensus.CensusTable.tile moveAndRange 7093 32 (by kernel_check_true)

theorem movesRange9 : Holds moveAndRange 7061 7125 :=
  (SpaceCensus.CensusTable.join tile9_0 tile9_1)

private theorem tile10_0 : Holds moveAndRange 7125 7157 :=
  @SpaceCensus.CensusTable.tile moveAndRange 7125 32 (by kernel_check_true)

private theorem tile10_1 : Holds moveAndRange 7157 7189 :=
  @SpaceCensus.CensusTable.tile moveAndRange 7157 32 (by kernel_check_true)

theorem movesRange10 : Holds moveAndRange 7125 7189 :=
  (SpaceCensus.CensusTable.join tile10_0 tile10_1)

private theorem tile11_0 : Holds moveAndRange 7189 7221 :=
  @SpaceCensus.CensusTable.tile moveAndRange 7189 32 (by kernel_check_true)

private theorem tile11_1 : Holds moveAndRange 7221 7253 :=
  @SpaceCensus.CensusTable.tile moveAndRange 7221 32 (by kernel_check_true)

theorem movesRange11 : Holds moveAndRange 7189 7253 :=
  (SpaceCensus.CensusTable.join tile11_0 tile11_1)

end Levine.RankThreeLowCharts.Chart2
