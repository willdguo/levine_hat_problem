import Levine.RankThreeLowCharts.Chart84SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart84
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 30539 30571 :=
  @SpaceCensus.CensusTable.tile moveAndRange 30539 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 30571 30603 :=
  @SpaceCensus.CensusTable.tile moveAndRange 30571 32 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 30539 30603 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

private theorem tile5_0 : Holds moveAndRange 30603 30635 :=
  @SpaceCensus.CensusTable.tile moveAndRange 30603 32 (by kernel_check_true)

private theorem tile5_1 : Holds moveAndRange 30635 30667 :=
  @SpaceCensus.CensusTable.tile moveAndRange 30635 32 (by kernel_check_true)

theorem movesRange5 : Holds moveAndRange 30603 30667 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

private theorem tile6_0 : Holds moveAndRange 30667 30699 :=
  @SpaceCensus.CensusTable.tile moveAndRange 30667 32 (by kernel_check_true)

private theorem tile6_1 : Holds moveAndRange 30699 30731 :=
  @SpaceCensus.CensusTable.tile moveAndRange 30699 32 (by kernel_check_true)

theorem movesRange6 : Holds moveAndRange 30667 30731 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

private theorem tile7_0 : Holds moveAndRange 30731 30763 :=
  @SpaceCensus.CensusTable.tile moveAndRange 30731 32 (by kernel_check_true)

private theorem tile7_1 : Holds moveAndRange 30763 30795 :=
  @SpaceCensus.CensusTable.tile moveAndRange 30763 32 (by kernel_check_true)

theorem movesRange7 : Holds moveAndRange 30731 30795 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

end Levine.RankThreeLowCharts.Chart84
