import Levine.RankThreeLowCharts.Chart4SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart4
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 8603 8635 :=
  @SpaceCensus.CensusTable.tile moveAndRange 8603 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 8635 8667 :=
  @SpaceCensus.CensusTable.tile moveAndRange 8635 32 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 8603 8667 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

private theorem tile5_0 : Holds moveAndRange 8667 8699 :=
  @SpaceCensus.CensusTable.tile moveAndRange 8667 32 (by kernel_check_true)

private theorem tile5_1 : Holds moveAndRange 8699 8731 :=
  @SpaceCensus.CensusTable.tile moveAndRange 8699 32 (by kernel_check_true)

theorem movesRange5 : Holds moveAndRange 8667 8731 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

private theorem tile6_0 : Holds moveAndRange 8731 8763 :=
  @SpaceCensus.CensusTable.tile moveAndRange 8731 32 (by kernel_check_true)

private theorem tile6_1 : Holds moveAndRange 8763 8795 :=
  @SpaceCensus.CensusTable.tile moveAndRange 8763 32 (by kernel_check_true)

theorem movesRange6 : Holds moveAndRange 8731 8795 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

private theorem tile7_0 : Holds moveAndRange 8795 8827 :=
  @SpaceCensus.CensusTable.tile moveAndRange 8795 32 (by kernel_check_true)

private theorem tile7_1 : Holds moveAndRange 8827 8859 :=
  @SpaceCensus.CensusTable.tile moveAndRange 8827 32 (by kernel_check_true)

theorem movesRange7 : Holds moveAndRange 8795 8859 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

end Levine.RankThreeLowCharts.Chart4
