import Levine.RankThreeLowCharts.Chart88SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart88
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile8_0 : Holds moveAndRange 31435 31467 :=
  @SpaceCensus.CensusTable.tile moveAndRange 31435 32 (by kernel_check_true)

private theorem tile8_1 : Holds moveAndRange 31467 31499 :=
  @SpaceCensus.CensusTable.tile moveAndRange 31467 32 (by kernel_check_true)

theorem movesRange8 : Holds moveAndRange 31435 31499 :=
  (SpaceCensus.CensusTable.join tile8_0 tile8_1)

private theorem tile9_0 : Holds moveAndRange 31499 31531 :=
  @SpaceCensus.CensusTable.tile moveAndRange 31499 32 (by kernel_check_true)

private theorem tile9_1 : Holds moveAndRange 31531 31563 :=
  @SpaceCensus.CensusTable.tile moveAndRange 31531 32 (by kernel_check_true)

theorem movesRange9 : Holds moveAndRange 31499 31563 :=
  (SpaceCensus.CensusTable.join tile9_0 tile9_1)

private theorem tile10_0 : Holds moveAndRange 31563 31590 :=
  @SpaceCensus.CensusTable.tile moveAndRange 31563 27 (by kernel_check_true)

theorem movesRange10 : Holds moveAndRange 31563 31590 :=
  tile10_0

end Levine.RankThreeLowCharts.Chart88
