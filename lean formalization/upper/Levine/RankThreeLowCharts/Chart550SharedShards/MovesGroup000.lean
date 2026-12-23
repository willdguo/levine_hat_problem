import Levine.RankThreeLowCharts.Chart550SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart550
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 83358 83390 :=
  @SpaceCensus.CensusTable.tile moveAndRange 83358 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 83390 83422 :=
  @SpaceCensus.CensusTable.tile moveAndRange 83390 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 83358 83422 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

private theorem tile1_0 : Holds moveAndRange 83422 83454 :=
  @SpaceCensus.CensusTable.tile moveAndRange 83422 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 83454 83486 :=
  @SpaceCensus.CensusTable.tile moveAndRange 83454 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 83422 83486 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

private theorem tile2_0 : Holds moveAndRange 83486 83518 :=
  @SpaceCensus.CensusTable.tile moveAndRange 83486 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 83518 83550 :=
  @SpaceCensus.CensusTable.tile moveAndRange 83518 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 83486 83550 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

private theorem tile3_0 : Holds moveAndRange 83550 83582 :=
  @SpaceCensus.CensusTable.tile moveAndRange 83550 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 83582 83614 :=
  @SpaceCensus.CensusTable.tile moveAndRange 83582 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 83550 83614 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart550
