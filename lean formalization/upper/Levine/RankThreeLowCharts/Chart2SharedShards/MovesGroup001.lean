import Levine.RankThreeLowCharts.Chart2SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart2
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 6741 6773 :=
  @SpaceCensus.CensusTable.tile moveAndRange 6741 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 6773 6805 :=
  @SpaceCensus.CensusTable.tile moveAndRange 6773 32 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 6741 6805 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

private theorem tile5_0 : Holds moveAndRange 6805 6837 :=
  @SpaceCensus.CensusTable.tile moveAndRange 6805 32 (by kernel_check_true)

private theorem tile5_1 : Holds moveAndRange 6837 6869 :=
  @SpaceCensus.CensusTable.tile moveAndRange 6837 32 (by kernel_check_true)

theorem movesRange5 : Holds moveAndRange 6805 6869 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

private theorem tile6_0 : Holds moveAndRange 6869 6901 :=
  @SpaceCensus.CensusTable.tile moveAndRange 6869 32 (by kernel_check_true)

private theorem tile6_1 : Holds moveAndRange 6901 6933 :=
  @SpaceCensus.CensusTable.tile moveAndRange 6901 32 (by kernel_check_true)

theorem movesRange6 : Holds moveAndRange 6869 6933 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

private theorem tile7_0 : Holds moveAndRange 6933 6965 :=
  @SpaceCensus.CensusTable.tile moveAndRange 6933 32 (by kernel_check_true)

private theorem tile7_1 : Holds moveAndRange 6965 6997 :=
  @SpaceCensus.CensusTable.tile moveAndRange 6965 32 (by kernel_check_true)

theorem movesRange7 : Holds moveAndRange 6933 6997 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

end Levine.RankThreeLowCharts.Chart2
