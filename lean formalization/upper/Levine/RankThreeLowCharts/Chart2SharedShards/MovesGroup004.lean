import Levine.RankThreeLowCharts.Chart2SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart2
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile16_0 : Holds moveAndRange 7509 7541 :=
  @SpaceCensus.CensusTable.tile moveAndRange 7509 32 (by kernel_check_true)

private theorem tile16_1 : Holds moveAndRange 7541 7573 :=
  @SpaceCensus.CensusTable.tile moveAndRange 7541 32 (by kernel_check_true)

theorem movesRange16 : Holds moveAndRange 7509 7573 :=
  (SpaceCensus.CensusTable.join tile16_0 tile16_1)

private theorem tile17_0 : Holds moveAndRange 7573 7605 :=
  @SpaceCensus.CensusTable.tile moveAndRange 7573 32 (by kernel_check_true)

private theorem tile17_1 : Holds moveAndRange 7605 7637 :=
  @SpaceCensus.CensusTable.tile moveAndRange 7605 32 (by kernel_check_true)

theorem movesRange17 : Holds moveAndRange 7573 7637 :=
  (SpaceCensus.CensusTable.join tile17_0 tile17_1)

private theorem tile18_0 : Holds moveAndRange 7637 7669 :=
  @SpaceCensus.CensusTable.tile moveAndRange 7637 32 (by kernel_check_true)

private theorem tile18_1 : Holds moveAndRange 7669 7701 :=
  @SpaceCensus.CensusTable.tile moveAndRange 7669 32 (by kernel_check_true)

theorem movesRange18 : Holds moveAndRange 7637 7701 :=
  (SpaceCensus.CensusTable.join tile18_0 tile18_1)

private theorem tile19_0 : Holds moveAndRange 7701 7733 :=
  @SpaceCensus.CensusTable.tile moveAndRange 7701 32 (by kernel_check_true)

private theorem tile19_1 : Holds moveAndRange 7733 7765 :=
  @SpaceCensus.CensusTable.tile moveAndRange 7733 32 (by kernel_check_true)

theorem movesRange19 : Holds moveAndRange 7701 7765 :=
  (SpaceCensus.CensusTable.join tile19_0 tile19_1)

end Levine.RankThreeLowCharts.Chart2
