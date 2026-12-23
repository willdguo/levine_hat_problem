import Levine.RankThreeLowCharts.Chart454SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart454
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile1_0 : Holds moveAndRange 73741 73773 :=
  @SpaceCensus.CensusTable.tile moveAndRange 73741 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 73773 73805 :=
  @SpaceCensus.CensusTable.tile moveAndRange 73773 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 73741 73805 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

end Levine.RankThreeLowCharts.Chart454
