import Levine.RankThreeLowCharts.Chart520SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart520
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 82016 82048 :=
  @SpaceCensus.CensusTable.tile moveAndRange 82016 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 82048 82080 :=
  @SpaceCensus.CensusTable.tile moveAndRange 82048 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 82016 82080 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

private theorem tile1_0 : Holds moveAndRange 82080 82112 :=
  @SpaceCensus.CensusTable.tile moveAndRange 82080 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 82112 82144 :=
  @SpaceCensus.CensusTable.tile moveAndRange 82112 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 82080 82144 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

private theorem tile2_0 : Holds moveAndRange 82144 82176 :=
  @SpaceCensus.CensusTable.tile moveAndRange 82144 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 82176 82208 :=
  @SpaceCensus.CensusTable.tile moveAndRange 82176 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 82144 82208 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

private theorem tile3_0 : Holds moveAndRange 82208 82240 :=
  @SpaceCensus.CensusTable.tile moveAndRange 82208 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 82240 82272 :=
  @SpaceCensus.CensusTable.tile moveAndRange 82240 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 82208 82272 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart520
