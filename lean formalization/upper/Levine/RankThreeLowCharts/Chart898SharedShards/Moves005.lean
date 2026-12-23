import Levine.RankThreeLowCharts.Chart898SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart898
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile5_0 : Holds moveAndRange 101167 101199 :=
  @SpaceCensus.CensusTable.tile moveAndRange 101167 32 (by kernel_check_true)

private theorem tile5_1 : Holds moveAndRange 101199 101215 :=
  @SpaceCensus.CensusTable.tile moveAndRange 101199 16 (by kernel_check_true)

theorem movesRange5 : Holds moveAndRange 101167 101215 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

end Levine.RankThreeLowCharts.Chart898
