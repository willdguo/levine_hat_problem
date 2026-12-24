import Levine.RankThreeLowCharts.Chart0SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart0
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile56_0 : Holds moveAndRange 3584 3616 :=
  @SpaceCensus.CensusTable.tile moveAndRange 3584 32 (by kernel_check_true)

private theorem tile56_1 : Holds moveAndRange 3616 3648 :=
  @SpaceCensus.CensusTable.tile moveAndRange 3616 32 (by kernel_check_true)

theorem movesRange56 : Holds moveAndRange 3584 3648 :=
  (SpaceCensus.CensusTable.join tile56_0 tile56_1)

private theorem tile57_0 : Holds moveAndRange 3648 3680 :=
  @SpaceCensus.CensusTable.tile moveAndRange 3648 32 (by kernel_check_true)

private theorem tile57_1 : Holds moveAndRange 3680 3712 :=
  @SpaceCensus.CensusTable.tile moveAndRange 3680 32 (by kernel_check_true)

theorem movesRange57 : Holds moveAndRange 3648 3712 :=
  (SpaceCensus.CensusTable.join tile57_0 tile57_1)

private theorem tile58_0 : Holds moveAndRange 3712 3744 :=
  @SpaceCensus.CensusTable.tile moveAndRange 3712 32 (by kernel_check_true)

private theorem tile58_1 : Holds moveAndRange 3744 3776 :=
  @SpaceCensus.CensusTable.tile moveAndRange 3744 32 (by kernel_check_true)

theorem movesRange58 : Holds moveAndRange 3712 3776 :=
  (SpaceCensus.CensusTable.join tile58_0 tile58_1)

private theorem tile59_0 : Holds moveAndRange 3776 3808 :=
  @SpaceCensus.CensusTable.tile moveAndRange 3776 32 (by kernel_check_true)

private theorem tile59_1 : Holds moveAndRange 3808 3840 :=
  @SpaceCensus.CensusTable.tile moveAndRange 3808 32 (by kernel_check_true)

theorem movesRange59 : Holds moveAndRange 3776 3840 :=
  (SpaceCensus.CensusTable.join tile59_0 tile59_1)

end Levine.RankThreeLowCharts.Chart0
