import Levine.RankThreeLowCharts.Chart850SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart850
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile7_0 : Holds moveAndRange 99443 99475 :=
  @SpaceCensus.CensusTable.tile moveAndRange 99443 32 (by kernel_check_true)

private theorem tile7_1 : Holds moveAndRange 99475 99507 :=
  @SpaceCensus.CensusTable.tile moveAndRange 99475 32 (by kernel_check_true)

theorem movesRange7 : Holds moveAndRange 99443 99507 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

end Levine.RankThreeLowCharts.Chart850
