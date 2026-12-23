import Levine.RankThreeLowCharts.Chart1257SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart1257
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 111692 111724 :=
  @SpaceCensus.CensusTable.tile moveAndRange 111692 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 111724 111756 :=
  @SpaceCensus.CensusTable.tile moveAndRange 111724 32 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 111692 111756 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

private theorem tile5_0 : Holds moveAndRange 111756 111761 :=
  @SpaceCensus.CensusTable.tile moveAndRange 111756 5 (by kernel_check_true)

theorem movesRange5 : Holds moveAndRange 111756 111761 :=
  tile5_0

end Levine.RankThreeLowCharts.Chart1257
