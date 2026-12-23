import Levine.RankThreeLowCharts.Chart1033SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart1033
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile1_0 : Holds moveAndRange 104903 104935 :=
  @SpaceCensus.CensusTable.tile moveAndRange 104903 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 104935 104967 :=
  @SpaceCensus.CensusTable.tile moveAndRange 104935 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 104903 104967 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

end Levine.RankThreeLowCharts.Chart1033
