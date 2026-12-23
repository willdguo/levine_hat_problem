import Levine.RankThreeLowCharts.Chart57SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart57
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 26247 26279 :=
  @SpaceCensus.CensusTable.tile moveAndRange 26247 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 26279 26311 :=
  @SpaceCensus.CensusTable.tile moveAndRange 26279 32 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 26247 26311 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

private theorem tile5_0 : Holds moveAndRange 26311 26343 :=
  @SpaceCensus.CensusTable.tile moveAndRange 26311 32 (by kernel_check_true)

private theorem tile5_1 : Holds moveAndRange 26343 26375 :=
  @SpaceCensus.CensusTable.tile moveAndRange 26343 32 (by kernel_check_true)

theorem movesRange5 : Holds moveAndRange 26311 26375 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

private theorem tile6_0 : Holds moveAndRange 26375 26407 :=
  @SpaceCensus.CensusTable.tile moveAndRange 26375 32 (by kernel_check_true)

private theorem tile6_1 : Holds moveAndRange 26407 26439 :=
  @SpaceCensus.CensusTable.tile moveAndRange 26407 32 (by kernel_check_true)

theorem movesRange6 : Holds moveAndRange 26375 26439 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

private theorem tile7_0 : Holds moveAndRange 26439 26471 :=
  @SpaceCensus.CensusTable.tile moveAndRange 26439 32 (by kernel_check_true)

private theorem tile7_1 : Holds moveAndRange 26471 26503 :=
  @SpaceCensus.CensusTable.tile moveAndRange 26471 32 (by kernel_check_true)

theorem movesRange7 : Holds moveAndRange 26439 26503 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

end Levine.RankThreeLowCharts.Chart57
