import Levine.RankThreeLowCharts.Chart631SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart631
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 87765 87797 :=
  @SpaceCensus.CensusTable.tile moveAndRange 87765 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 87797 87829 :=
  @SpaceCensus.CensusTable.tile moveAndRange 87797 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 87765 87829 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

private theorem tile1_0 : Holds moveAndRange 87829 87861 :=
  @SpaceCensus.CensusTable.tile moveAndRange 87829 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 87861 87893 :=
  @SpaceCensus.CensusTable.tile moveAndRange 87861 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 87829 87893 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

private theorem tile2_0 : Holds moveAndRange 87893 87925 :=
  @SpaceCensus.CensusTable.tile moveAndRange 87893 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 87925 87957 :=
  @SpaceCensus.CensusTable.tile moveAndRange 87925 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 87893 87957 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

private theorem tile3_0 : Holds moveAndRange 87957 87989 :=
  @SpaceCensus.CensusTable.tile moveAndRange 87957 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 87989 88021 :=
  @SpaceCensus.CensusTable.tile moveAndRange 87989 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 87957 88021 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart631
