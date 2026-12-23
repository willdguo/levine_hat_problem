import Levine.RankThreeLowCharts.Chart479SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart479
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 76817 76849 :=
  @SpaceCensus.CensusTable.tile moveAndRange 76817 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 76849 76881 :=
  @SpaceCensus.CensusTable.tile moveAndRange 76849 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 76817 76881 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

end Levine.RankThreeLowCharts.Chart479
