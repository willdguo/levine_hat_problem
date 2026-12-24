import Levine.RankThreeLowCharts.Chart55SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart55
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 23967 23999 :=
  @SpaceCensus.CensusTable.tile moveAndRange 23967 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 23999 24031 :=
  @SpaceCensus.CensusTable.tile moveAndRange 23999 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 23967 24031 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

private theorem tile1_0 : Holds moveAndRange 24031 24063 :=
  @SpaceCensus.CensusTable.tile moveAndRange 24031 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 24063 24095 :=
  @SpaceCensus.CensusTable.tile moveAndRange 24063 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 24031 24095 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

private theorem tile2_0 : Holds moveAndRange 24095 24127 :=
  @SpaceCensus.CensusTable.tile moveAndRange 24095 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 24127 24159 :=
  @SpaceCensus.CensusTable.tile moveAndRange 24127 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 24095 24159 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

private theorem tile3_0 : Holds moveAndRange 24159 24191 :=
  @SpaceCensus.CensusTable.tile moveAndRange 24159 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 24191 24223 :=
  @SpaceCensus.CensusTable.tile moveAndRange 24191 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 24159 24223 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart55
