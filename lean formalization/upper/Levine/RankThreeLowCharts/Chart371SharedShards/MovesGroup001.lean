import Levine.RankThreeLowCharts.Chart371SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart371
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 64077 64109 :=
  @SpaceCensus.CensusTable.tile moveAndRange 64077 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 64109 64141 :=
  @SpaceCensus.CensusTable.tile moveAndRange 64109 32 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 64077 64141 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

private theorem tile5_0 : Holds moveAndRange 64141 64173 :=
  @SpaceCensus.CensusTable.tile moveAndRange 64141 32 (by kernel_check_true)

private theorem tile5_1 : Holds moveAndRange 64173 64205 :=
  @SpaceCensus.CensusTable.tile moveAndRange 64173 32 (by kernel_check_true)

theorem movesRange5 : Holds moveAndRange 64141 64205 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

private theorem tile6_0 : Holds moveAndRange 64205 64237 :=
  @SpaceCensus.CensusTable.tile moveAndRange 64205 32 (by kernel_check_true)

private theorem tile6_1 : Holds moveAndRange 64237 64269 :=
  @SpaceCensus.CensusTable.tile moveAndRange 64237 32 (by kernel_check_true)

theorem movesRange6 : Holds moveAndRange 64205 64269 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

private theorem tile7_0 : Holds moveAndRange 64269 64301 :=
  @SpaceCensus.CensusTable.tile moveAndRange 64269 32 (by kernel_check_true)

private theorem tile7_1 : Holds moveAndRange 64301 64333 :=
  @SpaceCensus.CensusTable.tile moveAndRange 64301 32 (by kernel_check_true)

theorem movesRange7 : Holds moveAndRange 64269 64333 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

end Levine.RankThreeLowCharts.Chart371
