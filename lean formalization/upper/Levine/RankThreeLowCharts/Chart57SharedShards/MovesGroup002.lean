import Levine.RankThreeLowCharts.Chart57SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart57
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile8_0 : Holds moveAndRange 26503 26535 :=
  @SpaceCensus.CensusTable.tile moveAndRange 26503 32 (by kernel_check_true)

private theorem tile8_1 : Holds moveAndRange 26535 26567 :=
  @SpaceCensus.CensusTable.tile moveAndRange 26535 32 (by kernel_check_true)

theorem movesRange8 : Holds moveAndRange 26503 26567 :=
  (SpaceCensus.CensusTable.join tile8_0 tile8_1)

private theorem tile9_0 : Holds moveAndRange 26567 26599 :=
  @SpaceCensus.CensusTable.tile moveAndRange 26567 32 (by kernel_check_true)

private theorem tile9_1 : Holds moveAndRange 26599 26631 :=
  @SpaceCensus.CensusTable.tile moveAndRange 26599 32 (by kernel_check_true)

theorem movesRange9 : Holds moveAndRange 26567 26631 :=
  (SpaceCensus.CensusTable.join tile9_0 tile9_1)

private theorem tile10_0 : Holds moveAndRange 26631 26663 :=
  @SpaceCensus.CensusTable.tile moveAndRange 26631 32 (by kernel_check_true)

private theorem tile10_1 : Holds moveAndRange 26663 26695 :=
  @SpaceCensus.CensusTable.tile moveAndRange 26663 32 (by kernel_check_true)

theorem movesRange10 : Holds moveAndRange 26631 26695 :=
  (SpaceCensus.CensusTable.join tile10_0 tile10_1)

private theorem tile11_0 : Holds moveAndRange 26695 26727 :=
  @SpaceCensus.CensusTable.tile moveAndRange 26695 32 (by kernel_check_true)

private theorem tile11_1 : Holds moveAndRange 26727 26749 :=
  @SpaceCensus.CensusTable.tile moveAndRange 26727 22 (by kernel_check_true)

theorem movesRange11 : Holds moveAndRange 26695 26749 :=
  (SpaceCensus.CensusTable.join tile11_0 tile11_1)

end Levine.RankThreeLowCharts.Chart57
