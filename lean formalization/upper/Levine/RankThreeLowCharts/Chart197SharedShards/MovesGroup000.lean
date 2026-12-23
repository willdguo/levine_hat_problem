import Levine.RankThreeLowCharts.Chart197SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart197
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 44385 44417 :=
  @SpaceCensus.CensusTable.tile moveAndRange 44385 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 44417 44449 :=
  @SpaceCensus.CensusTable.tile moveAndRange 44417 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 44385 44449 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

private theorem tile1_0 : Holds moveAndRange 44449 44481 :=
  @SpaceCensus.CensusTable.tile moveAndRange 44449 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 44481 44513 :=
  @SpaceCensus.CensusTable.tile moveAndRange 44481 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 44449 44513 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

private theorem tile2_0 : Holds moveAndRange 44513 44545 :=
  @SpaceCensus.CensusTable.tile moveAndRange 44513 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 44545 44577 :=
  @SpaceCensus.CensusTable.tile moveAndRange 44545 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 44513 44577 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

private theorem tile3_0 : Holds moveAndRange 44577 44609 :=
  @SpaceCensus.CensusTable.tile moveAndRange 44577 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 44609 44641 :=
  @SpaceCensus.CensusTable.tile moveAndRange 44609 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 44577 44641 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart197
