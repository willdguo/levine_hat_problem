import Levine.RankThreeLowCharts.Chart747SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart747
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 93923 93955 :=
  @SpaceCensus.CensusTable.tile moveAndRange 93923 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 93955 93987 :=
  @SpaceCensus.CensusTable.tile moveAndRange 93955 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 93923 93987 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

private theorem tile1_0 : Holds moveAndRange 93987 94019 :=
  @SpaceCensus.CensusTable.tile moveAndRange 93987 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 94019 94051 :=
  @SpaceCensus.CensusTable.tile moveAndRange 94019 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 93987 94051 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

private theorem tile2_0 : Holds moveAndRange 94051 94083 :=
  @SpaceCensus.CensusTable.tile moveAndRange 94051 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 94083 94115 :=
  @SpaceCensus.CensusTable.tile moveAndRange 94083 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 94051 94115 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

private theorem tile3_0 : Holds moveAndRange 94115 94147 :=
  @SpaceCensus.CensusTable.tile moveAndRange 94115 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 94147 94179 :=
  @SpaceCensus.CensusTable.tile moveAndRange 94147 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 94115 94179 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart747
