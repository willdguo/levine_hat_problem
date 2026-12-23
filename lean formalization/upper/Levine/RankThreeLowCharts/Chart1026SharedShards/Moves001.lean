import Levine.RankThreeLowCharts.Chart1026SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart1026
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile1_0 : Holds moveAndRange 104414 104446 :=
  @SpaceCensus.CensusTable.tile moveAndRange 104414 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 104446 104478 :=
  @SpaceCensus.CensusTable.tile moveAndRange 104446 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 104414 104478 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

end Levine.RankThreeLowCharts.Chart1026
