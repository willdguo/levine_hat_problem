import Levine.RankThreeLowCharts.Chart20SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart20
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile12_0 : Holds moveAndRange 14730 14762 :=
  @SpaceCensus.CensusTable.tile moveAndRange 14730 32 (by kernel_check_true)

private theorem tile12_1 : Holds moveAndRange 14762 14792 :=
  @SpaceCensus.CensusTable.tile moveAndRange 14762 30 (by kernel_check_true)

theorem movesRange12 : Holds moveAndRange 14730 14792 :=
  (SpaceCensus.CensusTable.join tile12_0 tile12_1)

end Levine.RankThreeLowCharts.Chart20
