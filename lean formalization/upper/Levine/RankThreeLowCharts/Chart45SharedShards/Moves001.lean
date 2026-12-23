import Levine.RankThreeLowCharts.Chart45SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart45
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile1_0 : Holds moveAndRange 19876 19908 :=
  @SpaceCensus.CensusTable.tile moveAndRange 19876 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 19908 19940 :=
  @SpaceCensus.CensusTable.tile moveAndRange 19908 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 19876 19940 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

end Levine.RankThreeLowCharts.Chart45
