import Levine.RankThreeLowCharts.Chart23SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart23
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile20_0 : Holds moveAndRange 16072 16104 :=
  @SpaceCensus.CensusTable.tile moveAndRange 16072 32 (by kernel_check_true)

private theorem tile20_1 : Holds moveAndRange 16104 16136 :=
  @SpaceCensus.CensusTable.tile moveAndRange 16104 32 (by kernel_check_true)

theorem movesRange20 : Holds moveAndRange 16072 16136 :=
  (SpaceCensus.CensusTable.join tile20_0 tile20_1)

private theorem tile21_0 : Holds moveAndRange 16136 16168 :=
  @SpaceCensus.CensusTable.tile moveAndRange 16136 32 (by kernel_check_true)

private theorem tile21_1 : Holds moveAndRange 16168 16200 :=
  @SpaceCensus.CensusTable.tile moveAndRange 16168 32 (by kernel_check_true)

theorem movesRange21 : Holds moveAndRange 16136 16200 :=
  (SpaceCensus.CensusTable.join tile21_0 tile21_1)

private theorem tile22_0 : Holds moveAndRange 16200 16232 :=
  @SpaceCensus.CensusTable.tile moveAndRange 16200 32 (by kernel_check_true)

private theorem tile22_1 : Holds moveAndRange 16232 16264 :=
  @SpaceCensus.CensusTable.tile moveAndRange 16232 32 (by kernel_check_true)

theorem movesRange22 : Holds moveAndRange 16200 16264 :=
  (SpaceCensus.CensusTable.join tile22_0 tile22_1)

private theorem tile23_0 : Holds moveAndRange 16264 16296 :=
  @SpaceCensus.CensusTable.tile moveAndRange 16264 32 (by kernel_check_true)

private theorem tile23_1 : Holds moveAndRange 16296 16328 :=
  @SpaceCensus.CensusTable.tile moveAndRange 16296 32 (by kernel_check_true)

theorem movesRange23 : Holds moveAndRange 16264 16328 :=
  (SpaceCensus.CensusTable.join tile23_0 tile23_1)

end Levine.RankThreeLowCharts.Chart23
