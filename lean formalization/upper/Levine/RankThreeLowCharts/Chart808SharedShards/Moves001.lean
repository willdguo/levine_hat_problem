import Levine.RankThreeLowCharts.Chart808SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart808
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile1_0 : Holds moveAndRange 97696 97728 :=
  @SpaceCensus.CensusTable.tile moveAndRange 97696 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 97728 97760 :=
  @SpaceCensus.CensusTable.tile moveAndRange 97728 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 97696 97760 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

end Levine.RankThreeLowCharts.Chart808
