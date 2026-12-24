import Levine.RankThreeLowCharts.Chart0SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart0
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile36_0 : Holds moveAndRange 2304 2336 :=
  @SpaceCensus.CensusTable.tile moveAndRange 2304 32 (by kernel_check_true)

private theorem tile36_1 : Holds moveAndRange 2336 2368 :=
  @SpaceCensus.CensusTable.tile moveAndRange 2336 32 (by kernel_check_true)

theorem movesRange36 : Holds moveAndRange 2304 2368 :=
  (SpaceCensus.CensusTable.join tile36_0 tile36_1)

private theorem tile37_0 : Holds moveAndRange 2368 2400 :=
  @SpaceCensus.CensusTable.tile moveAndRange 2368 32 (by kernel_check_true)

private theorem tile37_1 : Holds moveAndRange 2400 2432 :=
  @SpaceCensus.CensusTable.tile moveAndRange 2400 32 (by kernel_check_true)

theorem movesRange37 : Holds moveAndRange 2368 2432 :=
  (SpaceCensus.CensusTable.join tile37_0 tile37_1)

private theorem tile38_0 : Holds moveAndRange 2432 2464 :=
  @SpaceCensus.CensusTable.tile moveAndRange 2432 32 (by kernel_check_true)

private theorem tile38_1 : Holds moveAndRange 2464 2496 :=
  @SpaceCensus.CensusTable.tile moveAndRange 2464 32 (by kernel_check_true)

theorem movesRange38 : Holds moveAndRange 2432 2496 :=
  (SpaceCensus.CensusTable.join tile38_0 tile38_1)

private theorem tile39_0 : Holds moveAndRange 2496 2528 :=
  @SpaceCensus.CensusTable.tile moveAndRange 2496 32 (by kernel_check_true)

private theorem tile39_1 : Holds moveAndRange 2528 2560 :=
  @SpaceCensus.CensusTable.tile moveAndRange 2528 32 (by kernel_check_true)

theorem movesRange39 : Holds moveAndRange 2496 2560 :=
  (SpaceCensus.CensusTable.join tile39_0 tile39_1)

end Levine.RankThreeLowCharts.Chart0
