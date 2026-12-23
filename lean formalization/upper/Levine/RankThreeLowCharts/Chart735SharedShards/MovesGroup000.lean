import Levine.RankThreeLowCharts.Chart735SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart735
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 93205 93237 :=
  @SpaceCensus.CensusTable.tile moveAndRange 93205 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 93237 93269 :=
  @SpaceCensus.CensusTable.tile moveAndRange 93237 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 93205 93269 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

private theorem tile1_0 : Holds moveAndRange 93269 93301 :=
  @SpaceCensus.CensusTable.tile moveAndRange 93269 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 93301 93333 :=
  @SpaceCensus.CensusTable.tile moveAndRange 93301 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 93269 93333 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

private theorem tile2_0 : Holds moveAndRange 93333 93365 :=
  @SpaceCensus.CensusTable.tile moveAndRange 93333 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 93365 93397 :=
  @SpaceCensus.CensusTable.tile moveAndRange 93365 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 93333 93397 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

private theorem tile3_0 : Holds moveAndRange 93397 93429 :=
  @SpaceCensus.CensusTable.tile moveAndRange 93397 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 93429 93461 :=
  @SpaceCensus.CensusTable.tile moveAndRange 93429 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 93397 93461 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart735
