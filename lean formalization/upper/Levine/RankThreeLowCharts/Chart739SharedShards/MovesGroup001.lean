import Levine.RankThreeLowCharts.Chart739SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart739
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 93829 93861 :=
  @SpaceCensus.CensusTable.tile moveAndRange 93829 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 93861 93893 :=
  @SpaceCensus.CensusTable.tile moveAndRange 93861 32 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 93829 93893 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

private theorem tile5_0 : Holds moveAndRange 93893 93923 :=
  @SpaceCensus.CensusTable.tile moveAndRange 93893 30 (by kernel_check_true)

theorem movesRange5 : Holds moveAndRange 93893 93923 :=
  tile5_0

end Levine.RankThreeLowCharts.Chart739
