import Levine.RankThreeLowCharts.Chart266SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart266
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 55719 55751 :=
  @SpaceCensus.CensusTable.tile moveAndRange 55719 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 55751 55783 :=
  @SpaceCensus.CensusTable.tile moveAndRange 55751 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 55719 55783 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

end Levine.RankThreeLowCharts.Chart266
