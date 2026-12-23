import Levine.RankThreeLowCharts.Chart90SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart90
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 31983 32015 :=
  @SpaceCensus.CensusTable.tile moveAndRange 31983 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 32015 32047 :=
  @SpaceCensus.CensusTable.tile moveAndRange 32015 32 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 31983 32047 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

private theorem tile5_0 : Holds moveAndRange 32047 32079 :=
  @SpaceCensus.CensusTable.tile moveAndRange 32047 32 (by kernel_check_true)

private theorem tile5_1 : Holds moveAndRange 32079 32111 :=
  @SpaceCensus.CensusTable.tile moveAndRange 32079 32 (by kernel_check_true)

theorem movesRange5 : Holds moveAndRange 32047 32111 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

private theorem tile6_0 : Holds moveAndRange 32111 32143 :=
  @SpaceCensus.CensusTable.tile moveAndRange 32111 32 (by kernel_check_true)

private theorem tile6_1 : Holds moveAndRange 32143 32175 :=
  @SpaceCensus.CensusTable.tile moveAndRange 32143 32 (by kernel_check_true)

theorem movesRange6 : Holds moveAndRange 32111 32175 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

private theorem tile7_0 : Holds moveAndRange 32175 32207 :=
  @SpaceCensus.CensusTable.tile moveAndRange 32175 32 (by kernel_check_true)

private theorem tile7_1 : Holds moveAndRange 32207 32239 :=
  @SpaceCensus.CensusTable.tile moveAndRange 32207 32 (by kernel_check_true)

theorem movesRange7 : Holds moveAndRange 32175 32239 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

end Levine.RankThreeLowCharts.Chart90
