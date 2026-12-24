import Levine.RankThreeLowCharts.Chart182SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart182
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile8_0 : Holds moveAndRange 42273 42305 :=
  @SpaceCensus.CensusTable.tile moveAndRange 42273 32 (by kernel_check_true)

private theorem tile8_1 : Holds moveAndRange 42305 42337 :=
  @SpaceCensus.CensusTable.tile moveAndRange 42305 32 (by kernel_check_true)

theorem movesRange8 : Holds moveAndRange 42273 42337 :=
  (SpaceCensus.CensusTable.join tile8_0 tile8_1)

private theorem tile9_0 : Holds moveAndRange 42337 42369 :=
  @SpaceCensus.CensusTable.tile moveAndRange 42337 32 (by kernel_check_true)

private theorem tile9_1 : Holds moveAndRange 42369 42401 :=
  @SpaceCensus.CensusTable.tile moveAndRange 42369 32 (by kernel_check_true)

theorem movesRange9 : Holds moveAndRange 42337 42401 :=
  (SpaceCensus.CensusTable.join tile9_0 tile9_1)

private theorem tile10_0 : Holds moveAndRange 42401 42433 :=
  @SpaceCensus.CensusTable.tile moveAndRange 42401 32 (by kernel_check_true)

private theorem tile10_1 : Holds moveAndRange 42433 42465 :=
  @SpaceCensus.CensusTable.tile moveAndRange 42433 32 (by kernel_check_true)

theorem movesRange10 : Holds moveAndRange 42401 42465 :=
  (SpaceCensus.CensusTable.join tile10_0 tile10_1)

private theorem tile11_0 : Holds moveAndRange 42465 42497 :=
  @SpaceCensus.CensusTable.tile moveAndRange 42465 32 (by kernel_check_true)

private theorem tile11_1 : Holds moveAndRange 42497 42529 :=
  @SpaceCensus.CensusTable.tile moveAndRange 42497 32 (by kernel_check_true)

theorem movesRange11 : Holds moveAndRange 42465 42529 :=
  (SpaceCensus.CensusTable.join tile11_0 tile11_1)

end Levine.RankThreeLowCharts.Chart182
