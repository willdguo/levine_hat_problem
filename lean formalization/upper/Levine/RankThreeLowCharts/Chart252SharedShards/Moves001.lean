import Levine.RankThreeLowCharts.Chart252SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart252
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile1_0 : Holds moveAndRange 50506 50538 :=
  @SpaceCensus.CensusTable.tile moveAndRange 50506 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 50538 50570 :=
  @SpaceCensus.CensusTable.tile moveAndRange 50538 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 50506 50570 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

end Levine.RankThreeLowCharts.Chart252
