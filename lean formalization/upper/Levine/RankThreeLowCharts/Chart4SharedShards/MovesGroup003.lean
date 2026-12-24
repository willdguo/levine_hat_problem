import Levine.RankThreeLowCharts.Chart4SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart4
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile12_0 : Holds moveAndRange 9115 9147 :=
  @SpaceCensus.CensusTable.tile moveAndRange 9115 32 (by kernel_check_true)

private theorem tile12_1 : Holds moveAndRange 9147 9179 :=
  @SpaceCensus.CensusTable.tile moveAndRange 9147 32 (by kernel_check_true)

theorem movesRange12 : Holds moveAndRange 9115 9179 :=
  (SpaceCensus.CensusTable.join tile12_0 tile12_1)

private theorem tile13_0 : Holds moveAndRange 9179 9211 :=
  @SpaceCensus.CensusTable.tile moveAndRange 9179 32 (by kernel_check_true)

private theorem tile13_1 : Holds moveAndRange 9211 9243 :=
  @SpaceCensus.CensusTable.tile moveAndRange 9211 32 (by kernel_check_true)

theorem movesRange13 : Holds moveAndRange 9179 9243 :=
  (SpaceCensus.CensusTable.join tile13_0 tile13_1)

private theorem tile14_0 : Holds moveAndRange 9243 9275 :=
  @SpaceCensus.CensusTable.tile moveAndRange 9243 32 (by kernel_check_true)

private theorem tile14_1 : Holds moveAndRange 9275 9307 :=
  @SpaceCensus.CensusTable.tile moveAndRange 9275 32 (by kernel_check_true)

theorem movesRange14 : Holds moveAndRange 9243 9307 :=
  (SpaceCensus.CensusTable.join tile14_0 tile14_1)

private theorem tile15_0 : Holds moveAndRange 9307 9339 :=
  @SpaceCensus.CensusTable.tile moveAndRange 9307 32 (by kernel_check_true)

private theorem tile15_1 : Holds moveAndRange 9339 9371 :=
  @SpaceCensus.CensusTable.tile moveAndRange 9339 32 (by kernel_check_true)

theorem movesRange15 : Holds moveAndRange 9307 9371 :=
  (SpaceCensus.CensusTable.join tile15_0 tile15_1)

end Levine.RankThreeLowCharts.Chart4
