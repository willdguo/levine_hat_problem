import Levine.RankThreeLowCharts.Chart2SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart2
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile12_0 : Holds moveAndRange 7253 7285 :=
  @SpaceCensus.CensusTable.tile moveAndRange 7253 32 (by kernel_check_true)

private theorem tile12_1 : Holds moveAndRange 7285 7317 :=
  @SpaceCensus.CensusTable.tile moveAndRange 7285 32 (by kernel_check_true)

theorem movesRange12 : Holds moveAndRange 7253 7317 :=
  (SpaceCensus.CensusTable.join tile12_0 tile12_1)

private theorem tile13_0 : Holds moveAndRange 7317 7349 :=
  @SpaceCensus.CensusTable.tile moveAndRange 7317 32 (by kernel_check_true)

private theorem tile13_1 : Holds moveAndRange 7349 7381 :=
  @SpaceCensus.CensusTable.tile moveAndRange 7349 32 (by kernel_check_true)

theorem movesRange13 : Holds moveAndRange 7317 7381 :=
  (SpaceCensus.CensusTable.join tile13_0 tile13_1)

private theorem tile14_0 : Holds moveAndRange 7381 7413 :=
  @SpaceCensus.CensusTable.tile moveAndRange 7381 32 (by kernel_check_true)

private theorem tile14_1 : Holds moveAndRange 7413 7445 :=
  @SpaceCensus.CensusTable.tile moveAndRange 7413 32 (by kernel_check_true)

theorem movesRange14 : Holds moveAndRange 7381 7445 :=
  (SpaceCensus.CensusTable.join tile14_0 tile14_1)

private theorem tile15_0 : Holds moveAndRange 7445 7477 :=
  @SpaceCensus.CensusTable.tile moveAndRange 7445 32 (by kernel_check_true)

private theorem tile15_1 : Holds moveAndRange 7477 7509 :=
  @SpaceCensus.CensusTable.tile moveAndRange 7477 32 (by kernel_check_true)

theorem movesRange15 : Holds moveAndRange 7445 7509 :=
  (SpaceCensus.CensusTable.join tile15_0 tile15_1)

end Levine.RankThreeLowCharts.Chart2
