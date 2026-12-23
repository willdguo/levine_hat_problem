import Levine.RankThreeLowCharts.Chart571SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart571
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 84933 84965 :=
  @SpaceCensus.CensusTable.tile moveAndRange 84933 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 84965 84997 :=
  @SpaceCensus.CensusTable.tile moveAndRange 84965 32 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 84933 84997 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

private theorem tile5_0 : Holds moveAndRange 84997 85029 :=
  @SpaceCensus.CensusTable.tile moveAndRange 84997 32 (by kernel_check_true)

private theorem tile5_1 : Holds moveAndRange 85029 85061 :=
  @SpaceCensus.CensusTable.tile moveAndRange 85029 32 (by kernel_check_true)

theorem movesRange5 : Holds moveAndRange 84997 85061 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

private theorem tile6_0 : Holds moveAndRange 85061 85066 :=
  @SpaceCensus.CensusTable.tile moveAndRange 85061 5 (by kernel_check_true)

theorem movesRange6 : Holds moveAndRange 85061 85066 :=
  tile6_0

end Levine.RankThreeLowCharts.Chart571
