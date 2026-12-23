import Levine.RankThreeLowCharts.Chart57SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart57
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 25991 26023 :=
  @SpaceCensus.CensusTable.tile moveAndRange 25991 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 26023 26055 :=
  @SpaceCensus.CensusTable.tile moveAndRange 26023 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 25991 26055 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

private theorem tile1_0 : Holds moveAndRange 26055 26087 :=
  @SpaceCensus.CensusTable.tile moveAndRange 26055 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 26087 26119 :=
  @SpaceCensus.CensusTable.tile moveAndRange 26087 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 26055 26119 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

private theorem tile2_0 : Holds moveAndRange 26119 26151 :=
  @SpaceCensus.CensusTable.tile moveAndRange 26119 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 26151 26183 :=
  @SpaceCensus.CensusTable.tile moveAndRange 26151 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 26119 26183 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

private theorem tile3_0 : Holds moveAndRange 26183 26215 :=
  @SpaceCensus.CensusTable.tile moveAndRange 26183 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 26215 26247 :=
  @SpaceCensus.CensusTable.tile moveAndRange 26215 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 26183 26247 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart57
