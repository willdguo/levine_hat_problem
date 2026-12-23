import Levine.RankThreeLowCharts.Chart44SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart44
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 19339 19371 :=
  @SpaceCensus.CensusTable.tile moveAndRange 19339 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 19371 19403 :=
  @SpaceCensus.CensusTable.tile moveAndRange 19371 32 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 19339 19403 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

private theorem tile5_0 : Holds moveAndRange 19403 19435 :=
  @SpaceCensus.CensusTable.tile moveAndRange 19403 32 (by kernel_check_true)

private theorem tile5_1 : Holds moveAndRange 19435 19467 :=
  @SpaceCensus.CensusTable.tile moveAndRange 19435 32 (by kernel_check_true)

theorem movesRange5 : Holds moveAndRange 19403 19467 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

private theorem tile6_0 : Holds moveAndRange 19467 19499 :=
  @SpaceCensus.CensusTable.tile moveAndRange 19467 32 (by kernel_check_true)

private theorem tile6_1 : Holds moveAndRange 19499 19531 :=
  @SpaceCensus.CensusTable.tile moveAndRange 19499 32 (by kernel_check_true)

theorem movesRange6 : Holds moveAndRange 19467 19531 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

private theorem tile7_0 : Holds moveAndRange 19531 19563 :=
  @SpaceCensus.CensusTable.tile moveAndRange 19531 32 (by kernel_check_true)

private theorem tile7_1 : Holds moveAndRange 19563 19595 :=
  @SpaceCensus.CensusTable.tile moveAndRange 19563 32 (by kernel_check_true)

theorem movesRange7 : Holds moveAndRange 19531 19595 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

end Levine.RankThreeLowCharts.Chart44
