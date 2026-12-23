import Levine.RankThreeLowCharts.Chart898SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart898
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile1_0 : Holds moveAndRange 100911 100943 :=
  @SpaceCensus.CensusTable.tile moveAndRange 100911 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 100943 100975 :=
  @SpaceCensus.CensusTable.tile moveAndRange 100943 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 100911 100975 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

end Levine.RankThreeLowCharts.Chart898
