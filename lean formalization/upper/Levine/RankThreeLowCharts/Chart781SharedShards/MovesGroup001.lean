import Levine.RankThreeLowCharts.Chart781SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart781
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 95515 95547 :=
  @SpaceCensus.CensusTable.tile moveAndRange 95515 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 95547 95579 :=
  @SpaceCensus.CensusTable.tile moveAndRange 95547 32 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 95515 95579 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

private theorem tile5_0 : Holds moveAndRange 95579 95611 :=
  @SpaceCensus.CensusTable.tile moveAndRange 95579 32 (by kernel_check_true)

private theorem tile5_1 : Holds moveAndRange 95611 95643 :=
  @SpaceCensus.CensusTable.tile moveAndRange 95611 32 (by kernel_check_true)

theorem movesRange5 : Holds moveAndRange 95579 95643 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

private theorem tile6_0 : Holds moveAndRange 95643 95675 :=
  @SpaceCensus.CensusTable.tile moveAndRange 95643 32 (by kernel_check_true)

private theorem tile6_1 : Holds moveAndRange 95675 95707 :=
  @SpaceCensus.CensusTable.tile moveAndRange 95675 32 (by kernel_check_true)

theorem movesRange6 : Holds moveAndRange 95643 95707 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

private theorem tile7_0 : Holds moveAndRange 95707 95739 :=
  @SpaceCensus.CensusTable.tile moveAndRange 95707 32 (by kernel_check_true)

private theorem tile7_1 : Holds moveAndRange 95739 95771 :=
  @SpaceCensus.CensusTable.tile moveAndRange 95739 32 (by kernel_check_true)

theorem movesRange7 : Holds moveAndRange 95707 95771 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

end Levine.RankThreeLowCharts.Chart781
