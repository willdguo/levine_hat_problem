import Levine.RankThreeLowCharts.Chart4SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart4
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile16_0 : Holds moveAndRange 9371 9403 :=
  @SpaceCensus.CensusTable.tile moveAndRange 9371 32 (by kernel_check_true)

private theorem tile16_1 : Holds moveAndRange 9403 9435 :=
  @SpaceCensus.CensusTable.tile moveAndRange 9403 32 (by kernel_check_true)

theorem movesRange16 : Holds moveAndRange 9371 9435 :=
  (SpaceCensus.CensusTable.join tile16_0 tile16_1)

private theorem tile17_0 : Holds moveAndRange 9435 9467 :=
  @SpaceCensus.CensusTable.tile moveAndRange 9435 32 (by kernel_check_true)

private theorem tile17_1 : Holds moveAndRange 9467 9499 :=
  @SpaceCensus.CensusTable.tile moveAndRange 9467 32 (by kernel_check_true)

theorem movesRange17 : Holds moveAndRange 9435 9499 :=
  (SpaceCensus.CensusTable.join tile17_0 tile17_1)

private theorem tile18_0 : Holds moveAndRange 9499 9531 :=
  @SpaceCensus.CensusTable.tile moveAndRange 9499 32 (by kernel_check_true)

private theorem tile18_1 : Holds moveAndRange 9531 9563 :=
  @SpaceCensus.CensusTable.tile moveAndRange 9531 32 (by kernel_check_true)

theorem movesRange18 : Holds moveAndRange 9499 9563 :=
  (SpaceCensus.CensusTable.join tile18_0 tile18_1)

private theorem tile19_0 : Holds moveAndRange 9563 9564 :=
  @SpaceCensus.CensusTable.tile moveAndRange 9563 1 (by kernel_check_true)

theorem movesRange19 : Holds moveAndRange 9563 9564 :=
  tile19_0

end Levine.RankThreeLowCharts.Chart4
