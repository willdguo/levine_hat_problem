import Levine.RankThreeLowCharts.Chart465SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart465
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 74549 74581 :=
  @SpaceCensus.CensusTable.tile moveAndRange 74549 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 74581 74613 :=
  @SpaceCensus.CensusTable.tile moveAndRange 74581 32 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 74549 74613 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

private theorem tile5_0 : Holds moveAndRange 74613 74645 :=
  @SpaceCensus.CensusTable.tile moveAndRange 74613 32 (by kernel_check_true)

private theorem tile5_1 : Holds moveAndRange 74645 74677 :=
  @SpaceCensus.CensusTable.tile moveAndRange 74645 32 (by kernel_check_true)

theorem movesRange5 : Holds moveAndRange 74613 74677 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

private theorem tile6_0 : Holds moveAndRange 74677 74709 :=
  @SpaceCensus.CensusTable.tile moveAndRange 74677 32 (by kernel_check_true)

private theorem tile6_1 : Holds moveAndRange 74709 74741 :=
  @SpaceCensus.CensusTable.tile moveAndRange 74709 32 (by kernel_check_true)

theorem movesRange6 : Holds moveAndRange 74677 74741 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

private theorem tile7_0 : Holds moveAndRange 74741 74773 :=
  @SpaceCensus.CensusTable.tile moveAndRange 74741 32 (by kernel_check_true)

private theorem tile7_1 : Holds moveAndRange 74773 74805 :=
  @SpaceCensus.CensusTable.tile moveAndRange 74773 32 (by kernel_check_true)

theorem movesRange7 : Holds moveAndRange 74741 74805 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

end Levine.RankThreeLowCharts.Chart465
