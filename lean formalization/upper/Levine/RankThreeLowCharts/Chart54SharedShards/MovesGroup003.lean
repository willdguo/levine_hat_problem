import Levine.RankThreeLowCharts.Chart54SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart54
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile12_0 : Holds moveAndRange 23576 23608 :=
  @SpaceCensus.CensusTable.tile moveAndRange 23576 32 (by kernel_check_true)

private theorem tile12_1 : Holds moveAndRange 23608 23640 :=
  @SpaceCensus.CensusTable.tile moveAndRange 23608 32 (by kernel_check_true)

theorem movesRange12 : Holds moveAndRange 23576 23640 :=
  (SpaceCensus.CensusTable.join tile12_0 tile12_1)

private theorem tile13_0 : Holds moveAndRange 23640 23672 :=
  @SpaceCensus.CensusTable.tile moveAndRange 23640 32 (by kernel_check_true)

private theorem tile13_1 : Holds moveAndRange 23672 23704 :=
  @SpaceCensus.CensusTable.tile moveAndRange 23672 32 (by kernel_check_true)

theorem movesRange13 : Holds moveAndRange 23640 23704 :=
  (SpaceCensus.CensusTable.join tile13_0 tile13_1)

private theorem tile14_0 : Holds moveAndRange 23704 23736 :=
  @SpaceCensus.CensusTable.tile moveAndRange 23704 32 (by kernel_check_true)

private theorem tile14_1 : Holds moveAndRange 23736 23768 :=
  @SpaceCensus.CensusTable.tile moveAndRange 23736 32 (by kernel_check_true)

theorem movesRange14 : Holds moveAndRange 23704 23768 :=
  (SpaceCensus.CensusTable.join tile14_0 tile14_1)

private theorem tile15_0 : Holds moveAndRange 23768 23800 :=
  @SpaceCensus.CensusTable.tile moveAndRange 23768 32 (by kernel_check_true)

private theorem tile15_1 : Holds moveAndRange 23800 23832 :=
  @SpaceCensus.CensusTable.tile moveAndRange 23800 32 (by kernel_check_true)

theorem movesRange15 : Holds moveAndRange 23768 23832 :=
  (SpaceCensus.CensusTable.join tile15_0 tile15_1)

end Levine.RankThreeLowCharts.Chart54
