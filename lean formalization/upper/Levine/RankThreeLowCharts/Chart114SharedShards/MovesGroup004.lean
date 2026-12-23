import Levine.RankThreeLowCharts.Chart114SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart114
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile16_0 : Holds moveAndRange 35373 35405 :=
  @SpaceCensus.CensusTable.tile moveAndRange 35373 32 (by kernel_check_true)

private theorem tile16_1 : Holds moveAndRange 35405 35437 :=
  @SpaceCensus.CensusTable.tile moveAndRange 35405 32 (by kernel_check_true)

theorem movesRange16 : Holds moveAndRange 35373 35437 :=
  (SpaceCensus.CensusTable.join tile16_0 tile16_1)

private theorem tile17_0 : Holds moveAndRange 35437 35469 :=
  @SpaceCensus.CensusTable.tile moveAndRange 35437 32 (by kernel_check_true)

private theorem tile17_1 : Holds moveAndRange 35469 35501 :=
  @SpaceCensus.CensusTable.tile moveAndRange 35469 32 (by kernel_check_true)

theorem movesRange17 : Holds moveAndRange 35437 35501 :=
  (SpaceCensus.CensusTable.join tile17_0 tile17_1)

private theorem tile18_0 : Holds moveAndRange 35501 35533 :=
  @SpaceCensus.CensusTable.tile moveAndRange 35501 32 (by kernel_check_true)

private theorem tile18_1 : Holds moveAndRange 35533 35565 :=
  @SpaceCensus.CensusTable.tile moveAndRange 35533 32 (by kernel_check_true)

theorem movesRange18 : Holds moveAndRange 35501 35565 :=
  (SpaceCensus.CensusTable.join tile18_0 tile18_1)

private theorem tile19_0 : Holds moveAndRange 35565 35597 :=
  @SpaceCensus.CensusTable.tile moveAndRange 35565 32 (by kernel_check_true)

private theorem tile19_1 : Holds moveAndRange 35597 35629 :=
  @SpaceCensus.CensusTable.tile moveAndRange 35597 32 (by kernel_check_true)

theorem movesRange19 : Holds moveAndRange 35565 35629 :=
  (SpaceCensus.CensusTable.join tile19_0 tile19_1)

end Levine.RankThreeLowCharts.Chart114
