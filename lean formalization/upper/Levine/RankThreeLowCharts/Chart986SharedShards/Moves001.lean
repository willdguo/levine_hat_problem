import Levine.RankThreeLowCharts.Chart986SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart986
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile1_0 : Holds moveAndRange 102980 103012 :=
  @SpaceCensus.CensusTable.tile moveAndRange 102980 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 103012 103044 :=
  @SpaceCensus.CensusTable.tile moveAndRange 103012 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 102980 103044 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

end Levine.RankThreeLowCharts.Chart986
