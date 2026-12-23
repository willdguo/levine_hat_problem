import Levine.RankThreeLowCharts.Chart739SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart739
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 93573 93605 :=
  @SpaceCensus.CensusTable.tile moveAndRange 93573 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 93605 93637 :=
  @SpaceCensus.CensusTable.tile moveAndRange 93605 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 93573 93637 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

private theorem tile1_0 : Holds moveAndRange 93637 93669 :=
  @SpaceCensus.CensusTable.tile moveAndRange 93637 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 93669 93701 :=
  @SpaceCensus.CensusTable.tile moveAndRange 93669 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 93637 93701 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

private theorem tile2_0 : Holds moveAndRange 93701 93733 :=
  @SpaceCensus.CensusTable.tile moveAndRange 93701 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 93733 93765 :=
  @SpaceCensus.CensusTable.tile moveAndRange 93733 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 93701 93765 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

private theorem tile3_0 : Holds moveAndRange 93765 93797 :=
  @SpaceCensus.CensusTable.tile moveAndRange 93765 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 93797 93829 :=
  @SpaceCensus.CensusTable.tile moveAndRange 93797 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 93765 93829 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart739
