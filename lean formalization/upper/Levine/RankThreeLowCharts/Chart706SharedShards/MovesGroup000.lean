import Levine.RankThreeLowCharts.Chart706SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart706
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 91121 91153 :=
  @SpaceCensus.CensusTable.tile moveAndRange 91121 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 91153 91185 :=
  @SpaceCensus.CensusTable.tile moveAndRange 91153 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 91121 91185 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

private theorem tile1_0 : Holds moveAndRange 91185 91217 :=
  @SpaceCensus.CensusTable.tile moveAndRange 91185 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 91217 91249 :=
  @SpaceCensus.CensusTable.tile moveAndRange 91217 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 91185 91249 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

private theorem tile2_0 : Holds moveAndRange 91249 91281 :=
  @SpaceCensus.CensusTable.tile moveAndRange 91249 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 91281 91313 :=
  @SpaceCensus.CensusTable.tile moveAndRange 91281 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 91249 91313 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

private theorem tile3_0 : Holds moveAndRange 91313 91345 :=
  @SpaceCensus.CensusTable.tile moveAndRange 91313 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 91345 91377 :=
  @SpaceCensus.CensusTable.tile moveAndRange 91345 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 91313 91377 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart706
