import Levine.RankThreeLowCharts.Chart9SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart9
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 11540 11572 :=
  @SpaceCensus.CensusTable.tile moveAndRange 11540 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 11572 11604 :=
  @SpaceCensus.CensusTable.tile moveAndRange 11572 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 11540 11604 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

private theorem tile1_0 : Holds moveAndRange 11604 11636 :=
  @SpaceCensus.CensusTable.tile moveAndRange 11604 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 11636 11668 :=
  @SpaceCensus.CensusTable.tile moveAndRange 11636 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 11604 11668 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

private theorem tile2_0 : Holds moveAndRange 11668 11700 :=
  @SpaceCensus.CensusTable.tile moveAndRange 11668 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 11700 11732 :=
  @SpaceCensus.CensusTable.tile moveAndRange 11700 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 11668 11732 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

private theorem tile3_0 : Holds moveAndRange 11732 11764 :=
  @SpaceCensus.CensusTable.tile moveAndRange 11732 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 11764 11796 :=
  @SpaceCensus.CensusTable.tile moveAndRange 11764 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 11732 11796 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart9
