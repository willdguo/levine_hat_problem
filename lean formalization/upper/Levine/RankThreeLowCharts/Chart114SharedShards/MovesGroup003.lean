import Levine.RankThreeLowCharts.Chart114SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart114
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile12_0 : Holds moveAndRange 35117 35149 :=
  @SpaceCensus.CensusTable.tile moveAndRange 35117 32 (by kernel_check_true)

private theorem tile12_1 : Holds moveAndRange 35149 35181 :=
  @SpaceCensus.CensusTable.tile moveAndRange 35149 32 (by kernel_check_true)

theorem movesRange12 : Holds moveAndRange 35117 35181 :=
  (SpaceCensus.CensusTable.join tile12_0 tile12_1)

private theorem tile13_0 : Holds moveAndRange 35181 35213 :=
  @SpaceCensus.CensusTable.tile moveAndRange 35181 32 (by kernel_check_true)

private theorem tile13_1 : Holds moveAndRange 35213 35245 :=
  @SpaceCensus.CensusTable.tile moveAndRange 35213 32 (by kernel_check_true)

theorem movesRange13 : Holds moveAndRange 35181 35245 :=
  (SpaceCensus.CensusTable.join tile13_0 tile13_1)

private theorem tile14_0 : Holds moveAndRange 35245 35277 :=
  @SpaceCensus.CensusTable.tile moveAndRange 35245 32 (by kernel_check_true)

private theorem tile14_1 : Holds moveAndRange 35277 35309 :=
  @SpaceCensus.CensusTable.tile moveAndRange 35277 32 (by kernel_check_true)

theorem movesRange14 : Holds moveAndRange 35245 35309 :=
  (SpaceCensus.CensusTable.join tile14_0 tile14_1)

private theorem tile15_0 : Holds moveAndRange 35309 35341 :=
  @SpaceCensus.CensusTable.tile moveAndRange 35309 32 (by kernel_check_true)

private theorem tile15_1 : Holds moveAndRange 35341 35373 :=
  @SpaceCensus.CensusTable.tile moveAndRange 35341 32 (by kernel_check_true)

theorem movesRange15 : Holds moveAndRange 35309 35373 :=
  (SpaceCensus.CensusTable.join tile15_0 tile15_1)

end Levine.RankThreeLowCharts.Chart114
