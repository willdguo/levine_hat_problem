import Levine.RankThreeLowCharts.Chart114SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart114
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 34349 34381 :=
  @SpaceCensus.CensusTable.tile moveAndRange 34349 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 34381 34413 :=
  @SpaceCensus.CensusTable.tile moveAndRange 34381 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 34349 34413 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

private theorem tile1_0 : Holds moveAndRange 34413 34445 :=
  @SpaceCensus.CensusTable.tile moveAndRange 34413 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 34445 34477 :=
  @SpaceCensus.CensusTable.tile moveAndRange 34445 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 34413 34477 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

private theorem tile2_0 : Holds moveAndRange 34477 34509 :=
  @SpaceCensus.CensusTable.tile moveAndRange 34477 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 34509 34541 :=
  @SpaceCensus.CensusTable.tile moveAndRange 34509 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 34477 34541 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

private theorem tile3_0 : Holds moveAndRange 34541 34573 :=
  @SpaceCensus.CensusTable.tile moveAndRange 34541 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 34573 34605 :=
  @SpaceCensus.CensusTable.tile moveAndRange 34573 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 34541 34605 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart114
