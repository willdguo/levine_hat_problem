import Levine.RankThreeLowCharts.Chart0SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart0
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile100_0 : Holds moveAndRange 6400 6432 :=
  @SpaceCensus.CensusTable.tile moveAndRange 6400 32 (by kernel_check_true)

private theorem tile100_1 : Holds moveAndRange 6432 6464 :=
  @SpaceCensus.CensusTable.tile moveAndRange 6432 32 (by kernel_check_true)

theorem movesRange100 : Holds moveAndRange 6400 6464 :=
  (SpaceCensus.CensusTable.join tile100_0 tile100_1)

private theorem tile101_0 : Holds moveAndRange 6464 6485 :=
  @SpaceCensus.CensusTable.tile moveAndRange 6464 21 (by kernel_check_true)

theorem movesRange101 : Holds moveAndRange 6464 6485 :=
  tile101_0

end Levine.RankThreeLowCharts.Chart0
