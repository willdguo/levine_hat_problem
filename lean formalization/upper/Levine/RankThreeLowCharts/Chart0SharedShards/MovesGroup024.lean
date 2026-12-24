import Levine.RankThreeLowCharts.Chart0SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart0
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile96_0 : Holds moveAndRange 6144 6176 :=
  @SpaceCensus.CensusTable.tile moveAndRange 6144 32 (by kernel_check_true)

private theorem tile96_1 : Holds moveAndRange 6176 6208 :=
  @SpaceCensus.CensusTable.tile moveAndRange 6176 32 (by kernel_check_true)

theorem movesRange96 : Holds moveAndRange 6144 6208 :=
  (SpaceCensus.CensusTable.join tile96_0 tile96_1)

private theorem tile97_0 : Holds moveAndRange 6208 6240 :=
  @SpaceCensus.CensusTable.tile moveAndRange 6208 32 (by kernel_check_true)

private theorem tile97_1 : Holds moveAndRange 6240 6272 :=
  @SpaceCensus.CensusTable.tile moveAndRange 6240 32 (by kernel_check_true)

theorem movesRange97 : Holds moveAndRange 6208 6272 :=
  (SpaceCensus.CensusTable.join tile97_0 tile97_1)

private theorem tile98_0 : Holds moveAndRange 6272 6304 :=
  @SpaceCensus.CensusTable.tile moveAndRange 6272 32 (by kernel_check_true)

private theorem tile98_1 : Holds moveAndRange 6304 6336 :=
  @SpaceCensus.CensusTable.tile moveAndRange 6304 32 (by kernel_check_true)

theorem movesRange98 : Holds moveAndRange 6272 6336 :=
  (SpaceCensus.CensusTable.join tile98_0 tile98_1)

private theorem tile99_0 : Holds moveAndRange 6336 6368 :=
  @SpaceCensus.CensusTable.tile moveAndRange 6336 32 (by kernel_check_true)

private theorem tile99_1 : Holds moveAndRange 6368 6400 :=
  @SpaceCensus.CensusTable.tile moveAndRange 6368 32 (by kernel_check_true)

theorem movesRange99 : Holds moveAndRange 6336 6400 :=
  (SpaceCensus.CensusTable.join tile99_0 tile99_1)

end Levine.RankThreeLowCharts.Chart0
