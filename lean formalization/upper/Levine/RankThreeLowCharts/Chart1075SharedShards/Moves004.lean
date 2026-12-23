import Levine.RankThreeLowCharts.Chart1075SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart1075
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 108591 108623 :=
  @SpaceCensus.CensusTable.tile moveAndRange 108591 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 108623 108655 :=
  @SpaceCensus.CensusTable.tile moveAndRange 108623 32 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 108591 108655 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

end Levine.RankThreeLowCharts.Chart1075
