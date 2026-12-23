import Levine.RankThreeLowCharts.Chart75SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart75
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 28011 28043 :=
  @SpaceCensus.CensusTable.tile moveAndRange 28011 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 28043 28075 :=
  @SpaceCensus.CensusTable.tile moveAndRange 28043 32 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 28011 28075 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

private theorem tile5_0 : Holds moveAndRange 28075 28105 :=
  @SpaceCensus.CensusTable.tile moveAndRange 28075 30 (by kernel_check_true)

theorem movesRange5 : Holds moveAndRange 28075 28105 :=
  tile5_0

end Levine.RankThreeLowCharts.Chart75
