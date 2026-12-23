import Levine.RankThreeLowCharts.Chart516SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart516
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile1_0 : Holds moveAndRange 81021 81053 :=
  @SpaceCensus.CensusTable.tile moveAndRange 81021 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 81053 81085 :=
  @SpaceCensus.CensusTable.tile moveAndRange 81053 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 81021 81085 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

end Levine.RankThreeLowCharts.Chart516
