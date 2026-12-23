import Levine.RankThreeLowCharts.Chart20SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart20
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile11_0 : Holds moveAndRange 14666 14698 :=
  @SpaceCensus.CensusTable.tile moveAndRange 14666 32 (by kernel_check_true)

private theorem tile11_1 : Holds moveAndRange 14698 14730 :=
  @SpaceCensus.CensusTable.tile moveAndRange 14698 32 (by kernel_check_true)

theorem movesRange11 : Holds moveAndRange 14666 14730 :=
  (SpaceCensus.CensusTable.join tile11_0 tile11_1)

end Levine.RankThreeLowCharts.Chart20
