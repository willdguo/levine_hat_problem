import Levine.RankThreeLowCharts.Chart2SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart2
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 6485 6517 :=
  @SpaceCensus.CensusTable.tile moveAndRange 6485 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 6517 6549 :=
  @SpaceCensus.CensusTable.tile moveAndRange 6517 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 6485 6549 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

private theorem tile1_0 : Holds moveAndRange 6549 6581 :=
  @SpaceCensus.CensusTable.tile moveAndRange 6549 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 6581 6613 :=
  @SpaceCensus.CensusTable.tile moveAndRange 6581 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 6549 6613 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

private theorem tile2_0 : Holds moveAndRange 6613 6645 :=
  @SpaceCensus.CensusTable.tile moveAndRange 6613 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 6645 6677 :=
  @SpaceCensus.CensusTable.tile moveAndRange 6645 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 6613 6677 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

private theorem tile3_0 : Holds moveAndRange 6677 6709 :=
  @SpaceCensus.CensusTable.tile moveAndRange 6677 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 6709 6741 :=
  @SpaceCensus.CensusTable.tile moveAndRange 6709 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 6677 6741 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart2
