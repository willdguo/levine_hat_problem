import Levine.RankThreeLowCharts.Chart454SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart454
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 73677 73709 :=
  @SpaceCensus.CensusTable.tile moveAndRange 73677 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 73709 73741 :=
  @SpaceCensus.CensusTable.tile moveAndRange 73709 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 73677 73741 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

end Levine.RankThreeLowCharts.Chart454
