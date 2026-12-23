import Levine.RankThreeLowCharts.Chart1257SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart1257
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 111436 111468 :=
  @SpaceCensus.CensusTable.tile moveAndRange 111436 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 111468 111500 :=
  @SpaceCensus.CensusTable.tile moveAndRange 111468 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 111436 111500 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

private theorem tile1_0 : Holds moveAndRange 111500 111532 :=
  @SpaceCensus.CensusTable.tile moveAndRange 111500 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 111532 111564 :=
  @SpaceCensus.CensusTable.tile moveAndRange 111532 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 111500 111564 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

private theorem tile2_0 : Holds moveAndRange 111564 111596 :=
  @SpaceCensus.CensusTable.tile moveAndRange 111564 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 111596 111628 :=
  @SpaceCensus.CensusTable.tile moveAndRange 111596 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 111564 111628 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

private theorem tile3_0 : Holds moveAndRange 111628 111660 :=
  @SpaceCensus.CensusTable.tile moveAndRange 111628 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 111660 111692 :=
  @SpaceCensus.CensusTable.tile moveAndRange 111660 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 111628 111692 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart1257
