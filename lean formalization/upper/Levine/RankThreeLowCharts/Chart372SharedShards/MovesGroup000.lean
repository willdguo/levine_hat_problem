import Levine.RankThreeLowCharts.Chart372SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart372
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 64367 64399 :=
  @SpaceCensus.CensusTable.tile moveAndRange 64367 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 64399 64431 :=
  @SpaceCensus.CensusTable.tile moveAndRange 64399 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 64367 64431 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

private theorem tile1_0 : Holds moveAndRange 64431 64463 :=
  @SpaceCensus.CensusTable.tile moveAndRange 64431 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 64463 64495 :=
  @SpaceCensus.CensusTable.tile moveAndRange 64463 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 64431 64495 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

private theorem tile2_0 : Holds moveAndRange 64495 64527 :=
  @SpaceCensus.CensusTable.tile moveAndRange 64495 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 64527 64559 :=
  @SpaceCensus.CensusTable.tile moveAndRange 64527 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 64495 64559 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

private theorem tile3_0 : Holds moveAndRange 64559 64591 :=
  @SpaceCensus.CensusTable.tile moveAndRange 64559 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 64591 64623 :=
  @SpaceCensus.CensusTable.tile moveAndRange 64591 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 64559 64623 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart372
