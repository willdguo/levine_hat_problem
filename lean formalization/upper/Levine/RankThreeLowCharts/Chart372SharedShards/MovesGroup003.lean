import Levine.RankThreeLowCharts.Chart372SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart372
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile12_0 : Holds moveAndRange 65135 65167 :=
  @SpaceCensus.CensusTable.tile moveAndRange 65135 32 (by kernel_check_true)

private theorem tile12_1 : Holds moveAndRange 65167 65199 :=
  @SpaceCensus.CensusTable.tile moveAndRange 65167 32 (by kernel_check_true)

theorem movesRange12 : Holds moveAndRange 65135 65199 :=
  (SpaceCensus.CensusTable.join tile12_0 tile12_1)

private theorem tile13_0 : Holds moveAndRange 65199 65231 :=
  @SpaceCensus.CensusTable.tile moveAndRange 65199 32 (by kernel_check_true)

private theorem tile13_1 : Holds moveAndRange 65231 65263 :=
  @SpaceCensus.CensusTable.tile moveAndRange 65231 32 (by kernel_check_true)

theorem movesRange13 : Holds moveAndRange 65199 65263 :=
  (SpaceCensus.CensusTable.join tile13_0 tile13_1)

private theorem tile14_0 : Holds moveAndRange 65263 65295 :=
  @SpaceCensus.CensusTable.tile moveAndRange 65263 32 (by kernel_check_true)

private theorem tile14_1 : Holds moveAndRange 65295 65327 :=
  @SpaceCensus.CensusTable.tile moveAndRange 65295 32 (by kernel_check_true)

theorem movesRange14 : Holds moveAndRange 65263 65327 :=
  (SpaceCensus.CensusTable.join tile14_0 tile14_1)

private theorem tile15_0 : Holds moveAndRange 65327 65359 :=
  @SpaceCensus.CensusTable.tile moveAndRange 65327 32 (by kernel_check_true)

private theorem tile15_1 : Holds moveAndRange 65359 65363 :=
  @SpaceCensus.CensusTable.tile moveAndRange 65359 4 (by kernel_check_true)

theorem movesRange15 : Holds moveAndRange 65327 65363 :=
  (SpaceCensus.CensusTable.join tile15_0 tile15_1)

end Levine.RankThreeLowCharts.Chart372
