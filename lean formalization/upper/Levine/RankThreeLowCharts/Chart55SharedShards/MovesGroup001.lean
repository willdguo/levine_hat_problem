import Levine.RankThreeLowCharts.Chart55SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart55
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 24223 24255 :=
  @SpaceCensus.CensusTable.tile moveAndRange 24223 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 24255 24287 :=
  @SpaceCensus.CensusTable.tile moveAndRange 24255 32 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 24223 24287 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

private theorem tile5_0 : Holds moveAndRange 24287 24319 :=
  @SpaceCensus.CensusTable.tile moveAndRange 24287 32 (by kernel_check_true)

private theorem tile5_1 : Holds moveAndRange 24319 24351 :=
  @SpaceCensus.CensusTable.tile moveAndRange 24319 32 (by kernel_check_true)

theorem movesRange5 : Holds moveAndRange 24287 24351 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

private theorem tile6_0 : Holds moveAndRange 24351 24383 :=
  @SpaceCensus.CensusTable.tile moveAndRange 24351 32 (by kernel_check_true)

private theorem tile6_1 : Holds moveAndRange 24383 24415 :=
  @SpaceCensus.CensusTable.tile moveAndRange 24383 32 (by kernel_check_true)

theorem movesRange6 : Holds moveAndRange 24351 24415 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

private theorem tile7_0 : Holds moveAndRange 24415 24447 :=
  @SpaceCensus.CensusTable.tile moveAndRange 24415 32 (by kernel_check_true)

private theorem tile7_1 : Holds moveAndRange 24447 24479 :=
  @SpaceCensus.CensusTable.tile moveAndRange 24447 32 (by kernel_check_true)

theorem movesRange7 : Holds moveAndRange 24415 24479 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

end Levine.RankThreeLowCharts.Chart55
