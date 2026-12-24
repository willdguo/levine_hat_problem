import Levine.RankThreeLowCharts.Chart83SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart83
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 29805 29837 :=
  @SpaceCensus.CensusTable.tile moveAndRange 29805 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 29837 29869 :=
  @SpaceCensus.CensusTable.tile moveAndRange 29837 32 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 29805 29869 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

private theorem tile5_0 : Holds moveAndRange 29869 29901 :=
  @SpaceCensus.CensusTable.tile moveAndRange 29869 32 (by kernel_check_true)

private theorem tile5_1 : Holds moveAndRange 29901 29933 :=
  @SpaceCensus.CensusTable.tile moveAndRange 29901 32 (by kernel_check_true)

theorem movesRange5 : Holds moveAndRange 29869 29933 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

private theorem tile6_0 : Holds moveAndRange 29933 29965 :=
  @SpaceCensus.CensusTable.tile moveAndRange 29933 32 (by kernel_check_true)

private theorem tile6_1 : Holds moveAndRange 29965 29997 :=
  @SpaceCensus.CensusTable.tile moveAndRange 29965 32 (by kernel_check_true)

theorem movesRange6 : Holds moveAndRange 29933 29997 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

private theorem tile7_0 : Holds moveAndRange 29997 30029 :=
  @SpaceCensus.CensusTable.tile moveAndRange 29997 32 (by kernel_check_true)

private theorem tile7_1 : Holds moveAndRange 30029 30061 :=
  @SpaceCensus.CensusTable.tile moveAndRange 30029 32 (by kernel_check_true)

theorem movesRange7 : Holds moveAndRange 29997 30061 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

end Levine.RankThreeLowCharts.Chart83
