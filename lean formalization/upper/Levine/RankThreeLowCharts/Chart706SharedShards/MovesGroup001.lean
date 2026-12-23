import Levine.RankThreeLowCharts.Chart706SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart706
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 91377 91409 :=
  @SpaceCensus.CensusTable.tile moveAndRange 91377 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 91409 91441 :=
  @SpaceCensus.CensusTable.tile moveAndRange 91409 32 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 91377 91441 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

private theorem tile5_0 : Holds moveAndRange 91441 91473 :=
  @SpaceCensus.CensusTable.tile moveAndRange 91441 32 (by kernel_check_true)

private theorem tile5_1 : Holds moveAndRange 91473 91505 :=
  @SpaceCensus.CensusTable.tile moveAndRange 91473 32 (by kernel_check_true)

theorem movesRange5 : Holds moveAndRange 91441 91505 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

private theorem tile6_0 : Holds moveAndRange 91505 91536 :=
  @SpaceCensus.CensusTable.tile moveAndRange 91505 31 (by kernel_check_true)

theorem movesRange6 : Holds moveAndRange 91505 91536 :=
  tile6_0

end Levine.RankThreeLowCharts.Chart706
