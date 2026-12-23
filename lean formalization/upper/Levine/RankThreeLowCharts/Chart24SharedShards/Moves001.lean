import Levine.RankThreeLowCharts.Chart24SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart24
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile1_0 : Holds moveAndRange 16538 16570 :=
  @SpaceCensus.CensusTable.tile moveAndRange 16538 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 16570 16602 :=
  @SpaceCensus.CensusTable.tile moveAndRange 16570 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 16538 16602 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

end Levine.RankThreeLowCharts.Chart24
