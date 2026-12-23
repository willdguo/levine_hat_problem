import Levine.RankThreeLowCharts.Chart473SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart473
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile5_0 : Holds moveAndRange 76444 76476 :=
  @SpaceCensus.CensusTable.tile moveAndRange 76444 32 (by kernel_check_true)

private theorem tile5_1 : Holds moveAndRange 76476 76508 :=
  @SpaceCensus.CensusTable.tile moveAndRange 76476 32 (by kernel_check_true)

theorem movesRange5 : Holds moveAndRange 76444 76508 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

end Levine.RankThreeLowCharts.Chart473
