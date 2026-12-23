import Levine.RankThreeLowCharts.Chart402SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart402
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile1_0 : Holds moveAndRange 66790 66822 :=
  @SpaceCensus.CensusTable.tile moveAndRange 66790 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 66822 66854 :=
  @SpaceCensus.CensusTable.tile moveAndRange 66822 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 66790 66854 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

end Levine.RankThreeLowCharts.Chart402
