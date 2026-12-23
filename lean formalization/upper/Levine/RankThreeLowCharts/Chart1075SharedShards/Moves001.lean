import Levine.RankThreeLowCharts.Chart1075SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart1075
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile1_0 : Holds moveAndRange 108399 108431 :=
  @SpaceCensus.CensusTable.tile moveAndRange 108399 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 108431 108463 :=
  @SpaceCensus.CensusTable.tile moveAndRange 108431 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 108399 108463 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

end Levine.RankThreeLowCharts.Chart1075
