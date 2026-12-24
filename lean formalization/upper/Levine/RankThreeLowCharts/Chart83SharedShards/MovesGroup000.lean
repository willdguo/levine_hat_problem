import Levine.RankThreeLowCharts.Chart83SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart83
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 29549 29581 :=
  @SpaceCensus.CensusTable.tile moveAndRange 29549 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 29581 29613 :=
  @SpaceCensus.CensusTable.tile moveAndRange 29581 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 29549 29613 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

private theorem tile1_0 : Holds moveAndRange 29613 29645 :=
  @SpaceCensus.CensusTable.tile moveAndRange 29613 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 29645 29677 :=
  @SpaceCensus.CensusTable.tile moveAndRange 29645 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 29613 29677 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

private theorem tile2_0 : Holds moveAndRange 29677 29709 :=
  @SpaceCensus.CensusTable.tile moveAndRange 29677 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 29709 29741 :=
  @SpaceCensus.CensusTable.tile moveAndRange 29709 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 29677 29741 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

private theorem tile3_0 : Holds moveAndRange 29741 29773 :=
  @SpaceCensus.CensusTable.tile moveAndRange 29741 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 29773 29805 :=
  @SpaceCensus.CensusTable.tile moveAndRange 29773 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 29741 29805 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart83
