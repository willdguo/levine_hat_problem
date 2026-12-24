import Levine.RankThreeLowCharts.Chart23SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart23
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 14792 14824 :=
  @SpaceCensus.CensusTable.tile moveAndRange 14792 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 14824 14856 :=
  @SpaceCensus.CensusTable.tile moveAndRange 14824 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 14792 14856 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

private theorem tile1_0 : Holds moveAndRange 14856 14888 :=
  @SpaceCensus.CensusTable.tile moveAndRange 14856 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 14888 14920 :=
  @SpaceCensus.CensusTable.tile moveAndRange 14888 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 14856 14920 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

private theorem tile2_0 : Holds moveAndRange 14920 14952 :=
  @SpaceCensus.CensusTable.tile moveAndRange 14920 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 14952 14984 :=
  @SpaceCensus.CensusTable.tile moveAndRange 14952 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 14920 14984 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

private theorem tile3_0 : Holds moveAndRange 14984 15016 :=
  @SpaceCensus.CensusTable.tile moveAndRange 14984 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 15016 15048 :=
  @SpaceCensus.CensusTable.tile moveAndRange 15016 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 14984 15048 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart23
