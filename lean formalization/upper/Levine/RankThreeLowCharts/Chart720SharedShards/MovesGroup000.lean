import Levine.RankThreeLowCharts.Chart720SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart720
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 91981 92013 :=
  @SpaceCensus.CensusTable.tile moveAndRange 91981 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 92013 92045 :=
  @SpaceCensus.CensusTable.tile moveAndRange 92013 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 91981 92045 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

private theorem tile1_0 : Holds moveAndRange 92045 92077 :=
  @SpaceCensus.CensusTable.tile moveAndRange 92045 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 92077 92109 :=
  @SpaceCensus.CensusTable.tile moveAndRange 92077 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 92045 92109 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

private theorem tile2_0 : Holds moveAndRange 92109 92141 :=
  @SpaceCensus.CensusTable.tile moveAndRange 92109 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 92141 92173 :=
  @SpaceCensus.CensusTable.tile moveAndRange 92141 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 92109 92173 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

private theorem tile3_0 : Holds moveAndRange 92173 92205 :=
  @SpaceCensus.CensusTable.tile moveAndRange 92173 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 92205 92237 :=
  @SpaceCensus.CensusTable.tile moveAndRange 92205 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 92173 92237 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart720
