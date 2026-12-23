import Levine.RankThreeLowCharts.Chart808SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart808
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 97632 97664 :=
  @SpaceCensus.CensusTable.tile moveAndRange 97632 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 97664 97696 :=
  @SpaceCensus.CensusTable.tile moveAndRange 97664 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 97632 97696 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

end Levine.RankThreeLowCharts.Chart808
