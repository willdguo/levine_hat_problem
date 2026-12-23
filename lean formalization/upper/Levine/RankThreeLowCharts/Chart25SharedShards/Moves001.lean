import Levine.RankThreeLowCharts.Chart25SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart25
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile1_0 : Holds moveAndRange 16982 17014 :=
  @SpaceCensus.CensusTable.tile moveAndRange 16982 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 17014 17046 :=
  @SpaceCensus.CensusTable.tile moveAndRange 17014 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 16982 17046 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

end Levine.RankThreeLowCharts.Chart25
