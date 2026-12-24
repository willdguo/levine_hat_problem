import Levine.RankThreeLowCharts.Chart437SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart437
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 71309 71341 :=
  @SpaceCensus.CensusTable.tile moveAndRange 71309 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 71341 71373 :=
  @SpaceCensus.CensusTable.tile moveAndRange 71341 32 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 71309 71373 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

private theorem tile5_0 : Holds moveAndRange 71373 71405 :=
  @SpaceCensus.CensusTable.tile moveAndRange 71373 32 (by kernel_check_true)

private theorem tile5_1 : Holds moveAndRange 71405 71437 :=
  @SpaceCensus.CensusTable.tile moveAndRange 71405 32 (by kernel_check_true)

theorem movesRange5 : Holds moveAndRange 71373 71437 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

private theorem tile6_0 : Holds moveAndRange 71437 71469 :=
  @SpaceCensus.CensusTable.tile moveAndRange 71437 32 (by kernel_check_true)

private theorem tile6_1 : Holds moveAndRange 71469 71501 :=
  @SpaceCensus.CensusTable.tile moveAndRange 71469 32 (by kernel_check_true)

theorem movesRange6 : Holds moveAndRange 71437 71501 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

private theorem tile7_0 : Holds moveAndRange 71501 71533 :=
  @SpaceCensus.CensusTable.tile moveAndRange 71501 32 (by kernel_check_true)

private theorem tile7_1 : Holds moveAndRange 71533 71565 :=
  @SpaceCensus.CensusTable.tile moveAndRange 71533 32 (by kernel_check_true)

theorem movesRange7 : Holds moveAndRange 71501 71565 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

end Levine.RankThreeLowCharts.Chart437
