import Levine.RankThreeLowCharts.Chart54SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart54
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 22808 22840 :=
  @SpaceCensus.CensusTable.tile moveAndRange 22808 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 22840 22872 :=
  @SpaceCensus.CensusTable.tile moveAndRange 22840 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 22808 22872 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

private theorem tile1_0 : Holds moveAndRange 22872 22904 :=
  @SpaceCensus.CensusTable.tile moveAndRange 22872 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 22904 22936 :=
  @SpaceCensus.CensusTable.tile moveAndRange 22904 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 22872 22936 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

private theorem tile2_0 : Holds moveAndRange 22936 22968 :=
  @SpaceCensus.CensusTable.tile moveAndRange 22936 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 22968 23000 :=
  @SpaceCensus.CensusTable.tile moveAndRange 22968 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 22936 23000 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

private theorem tile3_0 : Holds moveAndRange 23000 23032 :=
  @SpaceCensus.CensusTable.tile moveAndRange 23000 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 23032 23064 :=
  @SpaceCensus.CensusTable.tile moveAndRange 23032 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 23000 23064 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart54
