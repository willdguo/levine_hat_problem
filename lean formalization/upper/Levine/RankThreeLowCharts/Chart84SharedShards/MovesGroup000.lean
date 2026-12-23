import Levine.RankThreeLowCharts.Chart84SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart84
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 30283 30315 :=
  @SpaceCensus.CensusTable.tile moveAndRange 30283 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 30315 30347 :=
  @SpaceCensus.CensusTable.tile moveAndRange 30315 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 30283 30347 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

private theorem tile1_0 : Holds moveAndRange 30347 30379 :=
  @SpaceCensus.CensusTable.tile moveAndRange 30347 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 30379 30411 :=
  @SpaceCensus.CensusTable.tile moveAndRange 30379 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 30347 30411 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

private theorem tile2_0 : Holds moveAndRange 30411 30443 :=
  @SpaceCensus.CensusTable.tile moveAndRange 30411 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 30443 30475 :=
  @SpaceCensus.CensusTable.tile moveAndRange 30443 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 30411 30475 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

private theorem tile3_0 : Holds moveAndRange 30475 30507 :=
  @SpaceCensus.CensusTable.tile moveAndRange 30475 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 30507 30539 :=
  @SpaceCensus.CensusTable.tile moveAndRange 30507 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 30475 30539 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart84
