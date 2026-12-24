import Levine.RankThreeLowCharts.Chart55SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart55
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile16_0 : Holds moveAndRange 24991 25023 :=
  @SpaceCensus.CensusTable.tile moveAndRange 24991 32 (by kernel_check_true)

private theorem tile16_1 : Holds moveAndRange 25023 25055 :=
  @SpaceCensus.CensusTable.tile moveAndRange 25023 32 (by kernel_check_true)

theorem movesRange16 : Holds moveAndRange 24991 25055 :=
  (SpaceCensus.CensusTable.join tile16_0 tile16_1)

private theorem tile17_0 : Holds moveAndRange 25055 25087 :=
  @SpaceCensus.CensusTable.tile moveAndRange 25055 32 (by kernel_check_true)

private theorem tile17_1 : Holds moveAndRange 25087 25119 :=
  @SpaceCensus.CensusTable.tile moveAndRange 25087 32 (by kernel_check_true)

theorem movesRange17 : Holds moveAndRange 25055 25119 :=
  (SpaceCensus.CensusTable.join tile17_0 tile17_1)

private theorem tile18_0 : Holds moveAndRange 25119 25133 :=
  @SpaceCensus.CensusTable.tile moveAndRange 25119 14 (by kernel_check_true)

theorem movesRange18 : Holds moveAndRange 25119 25133 :=
  tile18_0

end Levine.RankThreeLowCharts.Chart55
