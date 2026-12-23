import Levine.RankThreeLowCharts.Chart792SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart792
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile1_0 : Holds moveAndRange 96937 96969 :=
  @SpaceCensus.CensusTable.tile moveAndRange 96937 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 96969 97001 :=
  @SpaceCensus.CensusTable.tile moveAndRange 96969 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 96937 97001 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

end Levine.RankThreeLowCharts.Chart792
