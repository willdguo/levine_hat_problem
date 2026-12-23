import Levine.RankThreeLowCharts.Chart51SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart51
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 20304 20336 :=
  @SpaceCensus.CensusTable.tile moveAndRange 20304 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 20336 20368 :=
  @SpaceCensus.CensusTable.tile moveAndRange 20336 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 20304 20368 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

private theorem tile1_0 : Holds moveAndRange 20368 20400 :=
  @SpaceCensus.CensusTable.tile moveAndRange 20368 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 20400 20432 :=
  @SpaceCensus.CensusTable.tile moveAndRange 20400 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 20368 20432 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

private theorem tile2_0 : Holds moveAndRange 20432 20464 :=
  @SpaceCensus.CensusTable.tile moveAndRange 20432 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 20464 20496 :=
  @SpaceCensus.CensusTable.tile moveAndRange 20464 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 20432 20496 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

private theorem tile3_0 : Holds moveAndRange 20496 20528 :=
  @SpaceCensus.CensusTable.tile moveAndRange 20496 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 20528 20560 :=
  @SpaceCensus.CensusTable.tile moveAndRange 20528 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 20496 20560 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart51
