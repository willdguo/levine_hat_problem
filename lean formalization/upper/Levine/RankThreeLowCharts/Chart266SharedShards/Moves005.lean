import Levine.RankThreeLowCharts.Chart266SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart266
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile5_0 : Holds moveAndRange 56039 56071 :=
  @SpaceCensus.CensusTable.tile moveAndRange 56039 32 (by kernel_check_true)

private theorem tile5_1 : Holds moveAndRange 56071 56103 :=
  @SpaceCensus.CensusTable.tile moveAndRange 56071 32 (by kernel_check_true)

theorem movesRange5 : Holds moveAndRange 56039 56103 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

end Levine.RankThreeLowCharts.Chart266
