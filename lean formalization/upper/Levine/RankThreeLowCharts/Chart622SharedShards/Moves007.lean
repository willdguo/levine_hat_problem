import Levine.RankThreeLowCharts.Chart622SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart622
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile7_0 : Holds moveAndRange 86911 86943 :=
  @SpaceCensus.CensusTable.tile moveAndRange 86911 32 (by kernel_check_true)

private theorem tile7_1 : Holds moveAndRange 86943 86975 :=
  @SpaceCensus.CensusTable.tile moveAndRange 86943 32 (by kernel_check_true)

theorem movesRange7 : Holds moveAndRange 86911 86975 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

end Levine.RankThreeLowCharts.Chart622
