import Levine.RankThreeLowCharts.Chart990SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart990
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile1_0 : Holds moveAndRange 103348 103380 :=
  @SpaceCensus.CensusTable.tile moveAndRange 103348 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 103380 103412 :=
  @SpaceCensus.CensusTable.tile moveAndRange 103380 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 103348 103412 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

end Levine.RankThreeLowCharts.Chart990
