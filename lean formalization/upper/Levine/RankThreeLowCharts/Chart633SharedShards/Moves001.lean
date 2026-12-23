import Levine.RankThreeLowCharts.Chart633SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart633
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile1_0 : Holds moveAndRange 88395 88427 :=
  @SpaceCensus.CensusTable.tile moveAndRange 88395 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 88427 88459 :=
  @SpaceCensus.CensusTable.tile moveAndRange 88427 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 88395 88459 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

end Levine.RankThreeLowCharts.Chart633
