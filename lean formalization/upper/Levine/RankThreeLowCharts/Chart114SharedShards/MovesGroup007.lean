import Levine.RankThreeLowCharts.Chart114SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart114
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile28_0 : Holds moveAndRange 36141 36173 :=
  @SpaceCensus.CensusTable.tile moveAndRange 36141 32 (by kernel_check_true)

private theorem tile28_1 : Holds moveAndRange 36173 36205 :=
  @SpaceCensus.CensusTable.tile moveAndRange 36173 32 (by kernel_check_true)

theorem movesRange28 : Holds moveAndRange 36141 36205 :=
  (SpaceCensus.CensusTable.join tile28_0 tile28_1)

private theorem tile29_0 : Holds moveAndRange 36205 36237 :=
  @SpaceCensus.CensusTable.tile moveAndRange 36205 32 (by kernel_check_true)

private theorem tile29_1 : Holds moveAndRange 36237 36269 :=
  @SpaceCensus.CensusTable.tile moveAndRange 36237 32 (by kernel_check_true)

theorem movesRange29 : Holds moveAndRange 36205 36269 :=
  (SpaceCensus.CensusTable.join tile29_0 tile29_1)

private theorem tile30_0 : Holds moveAndRange 36269 36301 :=
  @SpaceCensus.CensusTable.tile moveAndRange 36269 32 (by kernel_check_true)

private theorem tile30_1 : Holds moveAndRange 36301 36333 :=
  @SpaceCensus.CensusTable.tile moveAndRange 36301 32 (by kernel_check_true)

theorem movesRange30 : Holds moveAndRange 36269 36333 :=
  (SpaceCensus.CensusTable.join tile30_0 tile30_1)

private theorem tile31_0 : Holds moveAndRange 36333 36365 :=
  @SpaceCensus.CensusTable.tile moveAndRange 36333 32 (by kernel_check_true)

private theorem tile31_1 : Holds moveAndRange 36365 36397 :=
  @SpaceCensus.CensusTable.tile moveAndRange 36365 32 (by kernel_check_true)

theorem movesRange31 : Holds moveAndRange 36333 36397 :=
  (SpaceCensus.CensusTable.join tile31_0 tile31_1)

end Levine.RankThreeLowCharts.Chart114
