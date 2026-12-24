import Levine.RankThreeLowCharts.Chart435SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart435
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile12_0 : Holds moveAndRange 70234 70266 :=
  @SpaceCensus.CensusTable.tile moveAndRange 70234 32 (by kernel_check_true)

private theorem tile12_1 : Holds moveAndRange 70266 70298 :=
  @SpaceCensus.CensusTable.tile moveAndRange 70266 32 (by kernel_check_true)

theorem movesRange12 : Holds moveAndRange 70234 70298 :=
  (SpaceCensus.CensusTable.join tile12_0 tile12_1)

private theorem tile13_0 : Holds moveAndRange 70298 70330 :=
  @SpaceCensus.CensusTable.tile moveAndRange 70298 32 (by kernel_check_true)

private theorem tile13_1 : Holds moveAndRange 70330 70362 :=
  @SpaceCensus.CensusTable.tile moveAndRange 70330 32 (by kernel_check_true)

theorem movesRange13 : Holds moveAndRange 70298 70362 :=
  (SpaceCensus.CensusTable.join tile13_0 tile13_1)

private theorem tile14_0 : Holds moveAndRange 70362 70386 :=
  @SpaceCensus.CensusTable.tile moveAndRange 70362 24 (by kernel_check_true)

theorem movesRange14 : Holds moveAndRange 70362 70386 :=
  tile14_0

end Levine.RankThreeLowCharts.Chart435
