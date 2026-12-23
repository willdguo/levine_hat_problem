import Levine.RankThreeLowCharts.Chart891SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart891
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 100385 100417 :=
  @SpaceCensus.CensusTable.tile moveAndRange 100385 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 100417 100447 :=
  @SpaceCensus.CensusTable.tile moveAndRange 100417 30 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 100385 100447 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

end Levine.RankThreeLowCharts.Chart891
