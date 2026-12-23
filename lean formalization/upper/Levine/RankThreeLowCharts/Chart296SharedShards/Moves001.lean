import Levine.RankThreeLowCharts.Chart296SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart296
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile1_0 : Holds moveAndRange 58441 58473 :=
  @SpaceCensus.CensusTable.tile moveAndRange 58441 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 58473 58505 :=
  @SpaceCensus.CensusTable.tile moveAndRange 58473 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 58441 58505 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

end Levine.RankThreeLowCharts.Chart296
