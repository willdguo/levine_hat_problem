import Levine.RankThreeLowCharts.Chart55SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart55
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile12_0 : Holds moveAndRange 24735 24767 :=
  @SpaceCensus.CensusTable.tile moveAndRange 24735 32 (by kernel_check_true)

private theorem tile12_1 : Holds moveAndRange 24767 24799 :=
  @SpaceCensus.CensusTable.tile moveAndRange 24767 32 (by kernel_check_true)

theorem movesRange12 : Holds moveAndRange 24735 24799 :=
  (SpaceCensus.CensusTable.join tile12_0 tile12_1)

private theorem tile13_0 : Holds moveAndRange 24799 24831 :=
  @SpaceCensus.CensusTable.tile moveAndRange 24799 32 (by kernel_check_true)

private theorem tile13_1 : Holds moveAndRange 24831 24863 :=
  @SpaceCensus.CensusTable.tile moveAndRange 24831 32 (by kernel_check_true)

theorem movesRange13 : Holds moveAndRange 24799 24863 :=
  (SpaceCensus.CensusTable.join tile13_0 tile13_1)

private theorem tile14_0 : Holds moveAndRange 24863 24895 :=
  @SpaceCensus.CensusTable.tile moveAndRange 24863 32 (by kernel_check_true)

private theorem tile14_1 : Holds moveAndRange 24895 24927 :=
  @SpaceCensus.CensusTable.tile moveAndRange 24895 32 (by kernel_check_true)

theorem movesRange14 : Holds moveAndRange 24863 24927 :=
  (SpaceCensus.CensusTable.join tile14_0 tile14_1)

private theorem tile15_0 : Holds moveAndRange 24927 24959 :=
  @SpaceCensus.CensusTable.tile moveAndRange 24927 32 (by kernel_check_true)

private theorem tile15_1 : Holds moveAndRange 24959 24991 :=
  @SpaceCensus.CensusTable.tile moveAndRange 24959 32 (by kernel_check_true)

theorem movesRange15 : Holds moveAndRange 24927 24991 :=
  (SpaceCensus.CensusTable.join tile15_0 tile15_1)

end Levine.RankThreeLowCharts.Chart55
