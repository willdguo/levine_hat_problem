import Levine.RankThreeLowCharts.Chart83SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart83
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile8_0 : Holds moveAndRange 30061 30093 :=
  @SpaceCensus.CensusTable.tile moveAndRange 30061 32 (by kernel_check_true)

private theorem tile8_1 : Holds moveAndRange 30093 30125 :=
  @SpaceCensus.CensusTable.tile moveAndRange 30093 32 (by kernel_check_true)

theorem movesRange8 : Holds moveAndRange 30061 30125 :=
  (SpaceCensus.CensusTable.join tile8_0 tile8_1)

private theorem tile9_0 : Holds moveAndRange 30125 30157 :=
  @SpaceCensus.CensusTable.tile moveAndRange 30125 32 (by kernel_check_true)

private theorem tile9_1 : Holds moveAndRange 30157 30189 :=
  @SpaceCensus.CensusTable.tile moveAndRange 30157 32 (by kernel_check_true)

theorem movesRange9 : Holds moveAndRange 30125 30189 :=
  (SpaceCensus.CensusTable.join tile9_0 tile9_1)

private theorem tile10_0 : Holds moveAndRange 30189 30221 :=
  @SpaceCensus.CensusTable.tile moveAndRange 30189 32 (by kernel_check_true)

private theorem tile10_1 : Holds moveAndRange 30221 30253 :=
  @SpaceCensus.CensusTable.tile moveAndRange 30221 32 (by kernel_check_true)

theorem movesRange10 : Holds moveAndRange 30189 30253 :=
  (SpaceCensus.CensusTable.join tile10_0 tile10_1)

private theorem tile11_0 : Holds moveAndRange 30253 30283 :=
  @SpaceCensus.CensusTable.tile moveAndRange 30253 30 (by kernel_check_true)

theorem movesRange11 : Holds moveAndRange 30253 30283 :=
  tile11_0

end Levine.RankThreeLowCharts.Chart83
