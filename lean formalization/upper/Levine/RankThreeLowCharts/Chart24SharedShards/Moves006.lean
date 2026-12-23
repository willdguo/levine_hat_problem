import Levine.RankThreeLowCharts.Chart24SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart24
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile6_0 : Holds moveAndRange 16858 16890 :=
  @SpaceCensus.CensusTable.tile moveAndRange 16858 32 (by kernel_check_true)

private theorem tile6_1 : Holds moveAndRange 16890 16918 :=
  @SpaceCensus.CensusTable.tile moveAndRange 16890 28 (by kernel_check_true)

theorem movesRange6 : Holds moveAndRange 16858 16918 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

end Levine.RankThreeLowCharts.Chart24
