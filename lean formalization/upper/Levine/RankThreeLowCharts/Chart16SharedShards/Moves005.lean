import Levine.RankThreeLowCharts.Chart16SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart16
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile5_0 : Holds moveAndRange 13912 13944 :=
  @SpaceCensus.CensusTable.tile moveAndRange 13912 32 (by kernel_check_true)

private theorem tile5_1 : Holds moveAndRange 13944 13962 :=
  @SpaceCensus.CensusTable.tile moveAndRange 13944 18 (by kernel_check_true)

theorem movesRange5 : Holds moveAndRange 13912 13962 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

end Levine.RankThreeLowCharts.Chart16
