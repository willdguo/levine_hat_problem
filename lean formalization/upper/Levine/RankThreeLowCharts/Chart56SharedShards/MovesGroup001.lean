import Levine.RankThreeLowCharts.Chart56SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart56
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 25389 25421 :=
  @SpaceCensus.CensusTable.tile moveAndRange 25389 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 25421 25453 :=
  @SpaceCensus.CensusTable.tile moveAndRange 25421 32 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 25389 25453 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

private theorem tile5_0 : Holds moveAndRange 25453 25485 :=
  @SpaceCensus.CensusTable.tile moveAndRange 25453 32 (by kernel_check_true)

private theorem tile5_1 : Holds moveAndRange 25485 25517 :=
  @SpaceCensus.CensusTable.tile moveAndRange 25485 32 (by kernel_check_true)

theorem movesRange5 : Holds moveAndRange 25453 25517 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

private theorem tile6_0 : Holds moveAndRange 25517 25549 :=
  @SpaceCensus.CensusTable.tile moveAndRange 25517 32 (by kernel_check_true)

private theorem tile6_1 : Holds moveAndRange 25549 25581 :=
  @SpaceCensus.CensusTable.tile moveAndRange 25549 32 (by kernel_check_true)

theorem movesRange6 : Holds moveAndRange 25517 25581 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

private theorem tile7_0 : Holds moveAndRange 25581 25613 :=
  @SpaceCensus.CensusTable.tile moveAndRange 25581 32 (by kernel_check_true)

private theorem tile7_1 : Holds moveAndRange 25613 25645 :=
  @SpaceCensus.CensusTable.tile moveAndRange 25613 32 (by kernel_check_true)

theorem movesRange7 : Holds moveAndRange 25581 25645 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

end Levine.RankThreeLowCharts.Chart56
