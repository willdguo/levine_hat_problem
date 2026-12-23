import Levine.RankThreeLowCharts.Chart44SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart44
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile8_0 : Holds moveAndRange 19595 19627 :=
  @SpaceCensus.CensusTable.tile moveAndRange 19595 32 (by kernel_check_true)

private theorem tile8_1 : Holds moveAndRange 19627 19659 :=
  @SpaceCensus.CensusTable.tile moveAndRange 19627 32 (by kernel_check_true)

theorem movesRange8 : Holds moveAndRange 19595 19659 :=
  (SpaceCensus.CensusTable.join tile8_0 tile8_1)

private theorem tile9_0 : Holds moveAndRange 19659 19691 :=
  @SpaceCensus.CensusTable.tile moveAndRange 19659 32 (by kernel_check_true)

private theorem tile9_1 : Holds moveAndRange 19691 19723 :=
  @SpaceCensus.CensusTable.tile moveAndRange 19691 32 (by kernel_check_true)

theorem movesRange9 : Holds moveAndRange 19659 19723 :=
  (SpaceCensus.CensusTable.join tile9_0 tile9_1)

private theorem tile10_0 : Holds moveAndRange 19723 19755 :=
  @SpaceCensus.CensusTable.tile moveAndRange 19723 32 (by kernel_check_true)

private theorem tile10_1 : Holds moveAndRange 19755 19787 :=
  @SpaceCensus.CensusTable.tile moveAndRange 19755 32 (by kernel_check_true)

theorem movesRange10 : Holds moveAndRange 19723 19787 :=
  (SpaceCensus.CensusTable.join tile10_0 tile10_1)

private theorem tile11_0 : Holds moveAndRange 19787 19812 :=
  @SpaceCensus.CensusTable.tile moveAndRange 19787 25 (by kernel_check_true)

theorem movesRange11 : Holds moveAndRange 19787 19812 :=
  tile11_0

end Levine.RankThreeLowCharts.Chart44
