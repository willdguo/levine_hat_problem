import Levine.RankThreeLowCharts.Chart402SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart402
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 66726 66758 :=
  @SpaceCensus.CensusTable.tile moveAndRange 66726 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 66758 66790 :=
  @SpaceCensus.CensusTable.tile moveAndRange 66758 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 66726 66790 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

end Levine.RankThreeLowCharts.Chart402
