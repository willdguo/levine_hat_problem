import Levine.RankThreeLowCharts.Chart9SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart9
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile12_0 : Holds moveAndRange 12308 12340 :=
  @SpaceCensus.CensusTable.tile moveAndRange 12308 32 (by kernel_check_true)

private theorem tile12_1 : Holds moveAndRange 12340 12372 :=
  @SpaceCensus.CensusTable.tile moveAndRange 12340 32 (by kernel_check_true)

theorem movesRange12 : Holds moveAndRange 12308 12372 :=
  (SpaceCensus.CensusTable.join tile12_0 tile12_1)

private theorem tile13_0 : Holds moveAndRange 12372 12404 :=
  @SpaceCensus.CensusTable.tile moveAndRange 12372 32 (by kernel_check_true)

private theorem tile13_1 : Holds moveAndRange 12404 12436 :=
  @SpaceCensus.CensusTable.tile moveAndRange 12404 32 (by kernel_check_true)

theorem movesRange13 : Holds moveAndRange 12372 12436 :=
  (SpaceCensus.CensusTable.join tile13_0 tile13_1)

private theorem tile14_0 : Holds moveAndRange 12436 12468 :=
  @SpaceCensus.CensusTable.tile moveAndRange 12436 32 (by kernel_check_true)

private theorem tile14_1 : Holds moveAndRange 12468 12500 :=
  @SpaceCensus.CensusTable.tile moveAndRange 12468 32 (by kernel_check_true)

theorem movesRange14 : Holds moveAndRange 12436 12500 :=
  (SpaceCensus.CensusTable.join tile14_0 tile14_1)

private theorem tile15_0 : Holds moveAndRange 12500 12532 :=
  @SpaceCensus.CensusTable.tile moveAndRange 12500 32 (by kernel_check_true)

private theorem tile15_1 : Holds moveAndRange 12532 12564 :=
  @SpaceCensus.CensusTable.tile moveAndRange 12532 32 (by kernel_check_true)

theorem movesRange15 : Holds moveAndRange 12500 12564 :=
  (SpaceCensus.CensusTable.join tile15_0 tile15_1)

end Levine.RankThreeLowCharts.Chart9
