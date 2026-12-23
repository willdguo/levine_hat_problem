import Levine.RankThreeLowCharts.Chart264SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart264
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile10_0 : Holds moveAndRange 54852 54884 :=
  @SpaceCensus.CensusTable.tile moveAndRange 54852 32 (by kernel_check_true)

private theorem tile10_1 : Holds moveAndRange 54884 54916 :=
  @SpaceCensus.CensusTable.tile moveAndRange 54884 32 (by kernel_check_true)

theorem movesRange10 : Holds moveAndRange 54852 54916 :=
  (SpaceCensus.CensusTable.join tile10_0 tile10_1)

end Levine.RankThreeLowCharts.Chart264
