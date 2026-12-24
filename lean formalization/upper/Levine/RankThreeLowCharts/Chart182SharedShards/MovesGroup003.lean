import Levine.RankThreeLowCharts.Chart182SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart182
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile12_0 : Holds moveAndRange 42529 42561 :=
  @SpaceCensus.CensusTable.tile moveAndRange 42529 32 (by kernel_check_true)

private theorem tile12_1 : Holds moveAndRange 42561 42593 :=
  @SpaceCensus.CensusTable.tile moveAndRange 42561 32 (by kernel_check_true)

theorem movesRange12 : Holds moveAndRange 42529 42593 :=
  (SpaceCensus.CensusTable.join tile12_0 tile12_1)

private theorem tile13_0 : Holds moveAndRange 42593 42625 :=
  @SpaceCensus.CensusTable.tile moveAndRange 42593 32 (by kernel_check_true)

private theorem tile13_1 : Holds moveAndRange 42625 42657 :=
  @SpaceCensus.CensusTable.tile moveAndRange 42625 32 (by kernel_check_true)

theorem movesRange13 : Holds moveAndRange 42593 42657 :=
  (SpaceCensus.CensusTable.join tile13_0 tile13_1)

private theorem tile14_0 : Holds moveAndRange 42657 42689 :=
  @SpaceCensus.CensusTable.tile moveAndRange 42657 32 (by kernel_check_true)

private theorem tile14_1 : Holds moveAndRange 42689 42717 :=
  @SpaceCensus.CensusTable.tile moveAndRange 42689 28 (by kernel_check_true)

theorem movesRange14 : Holds moveAndRange 42657 42717 :=
  (SpaceCensus.CensusTable.join tile14_0 tile14_1)

end Levine.RankThreeLowCharts.Chart182
