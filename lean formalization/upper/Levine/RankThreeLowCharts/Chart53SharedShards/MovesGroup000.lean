import Levine.RankThreeLowCharts.Chart53SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart53
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 21643 21675 :=
  @SpaceCensus.CensusTable.tile moveAndRange 21643 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 21675 21707 :=
  @SpaceCensus.CensusTable.tile moveAndRange 21675 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 21643 21707 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

private theorem tile1_0 : Holds moveAndRange 21707 21739 :=
  @SpaceCensus.CensusTable.tile moveAndRange 21707 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 21739 21771 :=
  @SpaceCensus.CensusTable.tile moveAndRange 21739 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 21707 21771 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

private theorem tile2_0 : Holds moveAndRange 21771 21803 :=
  @SpaceCensus.CensusTable.tile moveAndRange 21771 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 21803 21835 :=
  @SpaceCensus.CensusTable.tile moveAndRange 21803 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 21771 21835 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

private theorem tile3_0 : Holds moveAndRange 21835 21867 :=
  @SpaceCensus.CensusTable.tile moveAndRange 21835 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 21867 21899 :=
  @SpaceCensus.CensusTable.tile moveAndRange 21867 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 21835 21899 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart53
