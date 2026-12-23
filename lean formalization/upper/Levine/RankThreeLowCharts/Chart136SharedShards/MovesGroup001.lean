import Levine.RankThreeLowCharts.Chart136SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart136
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 38508 38540 :=
  @SpaceCensus.CensusTable.tile moveAndRange 38508 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 38540 38572 :=
  @SpaceCensus.CensusTable.tile moveAndRange 38540 32 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 38508 38572 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

private theorem tile5_0 : Holds moveAndRange 38572 38604 :=
  @SpaceCensus.CensusTable.tile moveAndRange 38572 32 (by kernel_check_true)

private theorem tile5_1 : Holds moveAndRange 38604 38636 :=
  @SpaceCensus.CensusTable.tile moveAndRange 38604 32 (by kernel_check_true)

theorem movesRange5 : Holds moveAndRange 38572 38636 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

private theorem tile6_0 : Holds moveAndRange 38636 38668 :=
  @SpaceCensus.CensusTable.tile moveAndRange 38636 32 (by kernel_check_true)

private theorem tile6_1 : Holds moveAndRange 38668 38700 :=
  @SpaceCensus.CensusTable.tile moveAndRange 38668 32 (by kernel_check_true)

theorem movesRange6 : Holds moveAndRange 38636 38700 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

private theorem tile7_0 : Holds moveAndRange 38700 38732 :=
  @SpaceCensus.CensusTable.tile moveAndRange 38700 32 (by kernel_check_true)

private theorem tile7_1 : Holds moveAndRange 38732 38764 :=
  @SpaceCensus.CensusTable.tile moveAndRange 38732 32 (by kernel_check_true)

theorem movesRange7 : Holds moveAndRange 38700 38764 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

end Levine.RankThreeLowCharts.Chart136
