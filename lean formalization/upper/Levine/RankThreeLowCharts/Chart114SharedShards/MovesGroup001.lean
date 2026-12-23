import Levine.RankThreeLowCharts.Chart114SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart114
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 34605 34637 :=
  @SpaceCensus.CensusTable.tile moveAndRange 34605 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 34637 34669 :=
  @SpaceCensus.CensusTable.tile moveAndRange 34637 32 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 34605 34669 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

private theorem tile5_0 : Holds moveAndRange 34669 34701 :=
  @SpaceCensus.CensusTable.tile moveAndRange 34669 32 (by kernel_check_true)

private theorem tile5_1 : Holds moveAndRange 34701 34733 :=
  @SpaceCensus.CensusTable.tile moveAndRange 34701 32 (by kernel_check_true)

theorem movesRange5 : Holds moveAndRange 34669 34733 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

private theorem tile6_0 : Holds moveAndRange 34733 34765 :=
  @SpaceCensus.CensusTable.tile moveAndRange 34733 32 (by kernel_check_true)

private theorem tile6_1 : Holds moveAndRange 34765 34797 :=
  @SpaceCensus.CensusTable.tile moveAndRange 34765 32 (by kernel_check_true)

theorem movesRange6 : Holds moveAndRange 34733 34797 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

private theorem tile7_0 : Holds moveAndRange 34797 34829 :=
  @SpaceCensus.CensusTable.tile moveAndRange 34797 32 (by kernel_check_true)

private theorem tile7_1 : Holds moveAndRange 34829 34861 :=
  @SpaceCensus.CensusTable.tile moveAndRange 34829 32 (by kernel_check_true)

theorem movesRange7 : Holds moveAndRange 34797 34861 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

end Levine.RankThreeLowCharts.Chart114
