import Levine.RankThreeLowCharts.Chart0SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart0
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 256 288 :=
  @SpaceCensus.CensusTable.tile moveAndRange 256 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 288 320 :=
  @SpaceCensus.CensusTable.tile moveAndRange 288 32 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 256 320 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

private theorem tile5_0 : Holds moveAndRange 320 352 :=
  @SpaceCensus.CensusTable.tile moveAndRange 320 32 (by kernel_check_true)

private theorem tile5_1 : Holds moveAndRange 352 384 :=
  @SpaceCensus.CensusTable.tile moveAndRange 352 32 (by kernel_check_true)

theorem movesRange5 : Holds moveAndRange 320 384 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

private theorem tile6_0 : Holds moveAndRange 384 416 :=
  @SpaceCensus.CensusTable.tile moveAndRange 384 32 (by kernel_check_true)

private theorem tile6_1 : Holds moveAndRange 416 448 :=
  @SpaceCensus.CensusTable.tile moveAndRange 416 32 (by kernel_check_true)

theorem movesRange6 : Holds moveAndRange 384 448 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

private theorem tile7_0 : Holds moveAndRange 448 480 :=
  @SpaceCensus.CensusTable.tile moveAndRange 448 32 (by kernel_check_true)

private theorem tile7_1 : Holds moveAndRange 480 512 :=
  @SpaceCensus.CensusTable.tile moveAndRange 480 32 (by kernel_check_true)

theorem movesRange7 : Holds moveAndRange 448 512 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

end Levine.RankThreeLowCharts.Chart0
