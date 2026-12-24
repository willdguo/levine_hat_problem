import Levine.RankThreeLowCharts.Chart182SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart182
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 42017 42049 :=
  @SpaceCensus.CensusTable.tile moveAndRange 42017 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 42049 42081 :=
  @SpaceCensus.CensusTable.tile moveAndRange 42049 32 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 42017 42081 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

private theorem tile5_0 : Holds moveAndRange 42081 42113 :=
  @SpaceCensus.CensusTable.tile moveAndRange 42081 32 (by kernel_check_true)

private theorem tile5_1 : Holds moveAndRange 42113 42145 :=
  @SpaceCensus.CensusTable.tile moveAndRange 42113 32 (by kernel_check_true)

theorem movesRange5 : Holds moveAndRange 42081 42145 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

private theorem tile6_0 : Holds moveAndRange 42145 42177 :=
  @SpaceCensus.CensusTable.tile moveAndRange 42145 32 (by kernel_check_true)

private theorem tile6_1 : Holds moveAndRange 42177 42209 :=
  @SpaceCensus.CensusTable.tile moveAndRange 42177 32 (by kernel_check_true)

theorem movesRange6 : Holds moveAndRange 42145 42209 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

private theorem tile7_0 : Holds moveAndRange 42209 42241 :=
  @SpaceCensus.CensusTable.tile moveAndRange 42209 32 (by kernel_check_true)

private theorem tile7_1 : Holds moveAndRange 42241 42273 :=
  @SpaceCensus.CensusTable.tile moveAndRange 42241 32 (by kernel_check_true)

theorem movesRange7 : Holds moveAndRange 42209 42273 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

end Levine.RankThreeLowCharts.Chart182
