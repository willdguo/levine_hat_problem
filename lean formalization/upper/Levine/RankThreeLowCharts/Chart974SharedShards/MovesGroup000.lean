import Levine.RankThreeLowCharts.Chart974SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart974
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 101920 101952 :=
  @SpaceCensus.CensusTable.tile moveAndRange 101920 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 101952 101984 :=
  @SpaceCensus.CensusTable.tile moveAndRange 101952 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 101920 101984 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

private theorem tile1_0 : Holds moveAndRange 101984 102016 :=
  @SpaceCensus.CensusTable.tile moveAndRange 101984 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 102016 102048 :=
  @SpaceCensus.CensusTable.tile moveAndRange 102016 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 101984 102048 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

private theorem tile2_0 : Holds moveAndRange 102048 102080 :=
  @SpaceCensus.CensusTable.tile moveAndRange 102048 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 102080 102112 :=
  @SpaceCensus.CensusTable.tile moveAndRange 102080 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 102048 102112 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

private theorem tile3_0 : Holds moveAndRange 102112 102144 :=
  @SpaceCensus.CensusTable.tile moveAndRange 102112 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 102144 102176 :=
  @SpaceCensus.CensusTable.tile moveAndRange 102144 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 102112 102176 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart974
