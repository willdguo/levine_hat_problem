import Levine.RankThreeLowCharts.Chart436SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart436
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 70386 70418 :=
  @SpaceCensus.CensusTable.tile moveAndRange 70386 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 70418 70450 :=
  @SpaceCensus.CensusTable.tile moveAndRange 70418 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 70386 70450 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

private theorem tile1_0 : Holds moveAndRange 70450 70482 :=
  @SpaceCensus.CensusTable.tile moveAndRange 70450 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 70482 70514 :=
  @SpaceCensus.CensusTable.tile moveAndRange 70482 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 70450 70514 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

private theorem tile2_0 : Holds moveAndRange 70514 70546 :=
  @SpaceCensus.CensusTable.tile moveAndRange 70514 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 70546 70578 :=
  @SpaceCensus.CensusTable.tile moveAndRange 70546 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 70514 70578 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

private theorem tile3_0 : Holds moveAndRange 70578 70610 :=
  @SpaceCensus.CensusTable.tile moveAndRange 70578 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 70610 70642 :=
  @SpaceCensus.CensusTable.tile moveAndRange 70610 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 70578 70642 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart436
