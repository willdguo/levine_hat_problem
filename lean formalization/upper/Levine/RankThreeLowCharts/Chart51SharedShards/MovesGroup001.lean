import Levine.RankThreeLowCharts.Chart51SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart51
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 20560 20592 :=
  @SpaceCensus.CensusTable.tile moveAndRange 20560 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 20592 20624 :=
  @SpaceCensus.CensusTable.tile moveAndRange 20592 32 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 20560 20624 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

private theorem tile5_0 : Holds moveAndRange 20624 20656 :=
  @SpaceCensus.CensusTable.tile moveAndRange 20624 32 (by kernel_check_true)

private theorem tile5_1 : Holds moveAndRange 20656 20688 :=
  @SpaceCensus.CensusTable.tile moveAndRange 20656 32 (by kernel_check_true)

theorem movesRange5 : Holds moveAndRange 20624 20688 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

private theorem tile6_0 : Holds moveAndRange 20688 20720 :=
  @SpaceCensus.CensusTable.tile moveAndRange 20688 32 (by kernel_check_true)

private theorem tile6_1 : Holds moveAndRange 20720 20752 :=
  @SpaceCensus.CensusTable.tile moveAndRange 20720 32 (by kernel_check_true)

theorem movesRange6 : Holds moveAndRange 20688 20752 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

private theorem tile7_0 : Holds moveAndRange 20752 20784 :=
  @SpaceCensus.CensusTable.tile moveAndRange 20752 32 (by kernel_check_true)

private theorem tile7_1 : Holds moveAndRange 20784 20816 :=
  @SpaceCensus.CensusTable.tile moveAndRange 20784 32 (by kernel_check_true)

theorem movesRange7 : Holds moveAndRange 20752 20816 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

end Levine.RankThreeLowCharts.Chart51
