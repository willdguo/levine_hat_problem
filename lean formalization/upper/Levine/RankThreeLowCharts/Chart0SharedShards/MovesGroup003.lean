import Levine.RankThreeLowCharts.Chart0SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart0
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile12_0 : Holds moveAndRange 768 800 :=
  @SpaceCensus.CensusTable.tile moveAndRange 768 32 (by kernel_check_true)

private theorem tile12_1 : Holds moveAndRange 800 832 :=
  @SpaceCensus.CensusTable.tile moveAndRange 800 32 (by kernel_check_true)

theorem movesRange12 : Holds moveAndRange 768 832 :=
  (SpaceCensus.CensusTable.join tile12_0 tile12_1)

private theorem tile13_0 : Holds moveAndRange 832 864 :=
  @SpaceCensus.CensusTable.tile moveAndRange 832 32 (by kernel_check_true)

private theorem tile13_1 : Holds moveAndRange 864 896 :=
  @SpaceCensus.CensusTable.tile moveAndRange 864 32 (by kernel_check_true)

theorem movesRange13 : Holds moveAndRange 832 896 :=
  (SpaceCensus.CensusTable.join tile13_0 tile13_1)

private theorem tile14_0 : Holds moveAndRange 896 928 :=
  @SpaceCensus.CensusTable.tile moveAndRange 896 32 (by kernel_check_true)

private theorem tile14_1 : Holds moveAndRange 928 960 :=
  @SpaceCensus.CensusTable.tile moveAndRange 928 32 (by kernel_check_true)

theorem movesRange14 : Holds moveAndRange 896 960 :=
  (SpaceCensus.CensusTable.join tile14_0 tile14_1)

private theorem tile15_0 : Holds moveAndRange 960 992 :=
  @SpaceCensus.CensusTable.tile moveAndRange 960 32 (by kernel_check_true)

private theorem tile15_1 : Holds moveAndRange 992 1024 :=
  @SpaceCensus.CensusTable.tile moveAndRange 992 32 (by kernel_check_true)

theorem movesRange15 : Holds moveAndRange 960 1024 :=
  (SpaceCensus.CensusTable.join tile15_0 tile15_1)

end Levine.RankThreeLowCharts.Chart0
