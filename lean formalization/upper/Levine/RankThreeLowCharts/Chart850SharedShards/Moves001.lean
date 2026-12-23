import Levine.RankThreeLowCharts.Chart850SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart850
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile1_0 : Holds moveAndRange 99059 99091 :=
  @SpaceCensus.CensusTable.tile moveAndRange 99059 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 99091 99123 :=
  @SpaceCensus.CensusTable.tile moveAndRange 99091 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 99059 99123 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

end Levine.RankThreeLowCharts.Chart850
