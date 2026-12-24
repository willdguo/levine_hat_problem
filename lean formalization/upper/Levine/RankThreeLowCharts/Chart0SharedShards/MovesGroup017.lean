import Levine.RankThreeLowCharts.Chart0SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart0
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile68_0 : Holds moveAndRange 4352 4384 :=
  @SpaceCensus.CensusTable.tile moveAndRange 4352 32 (by kernel_check_true)

private theorem tile68_1 : Holds moveAndRange 4384 4416 :=
  @SpaceCensus.CensusTable.tile moveAndRange 4384 32 (by kernel_check_true)

theorem movesRange68 : Holds moveAndRange 4352 4416 :=
  (SpaceCensus.CensusTable.join tile68_0 tile68_1)

private theorem tile69_0 : Holds moveAndRange 4416 4448 :=
  @SpaceCensus.CensusTable.tile moveAndRange 4416 32 (by kernel_check_true)

private theorem tile69_1 : Holds moveAndRange 4448 4480 :=
  @SpaceCensus.CensusTable.tile moveAndRange 4448 32 (by kernel_check_true)

theorem movesRange69 : Holds moveAndRange 4416 4480 :=
  (SpaceCensus.CensusTable.join tile69_0 tile69_1)

private theorem tile70_0 : Holds moveAndRange 4480 4512 :=
  @SpaceCensus.CensusTable.tile moveAndRange 4480 32 (by kernel_check_true)

private theorem tile70_1 : Holds moveAndRange 4512 4544 :=
  @SpaceCensus.CensusTable.tile moveAndRange 4512 32 (by kernel_check_true)

theorem movesRange70 : Holds moveAndRange 4480 4544 :=
  (SpaceCensus.CensusTable.join tile70_0 tile70_1)

private theorem tile71_0 : Holds moveAndRange 4544 4576 :=
  @SpaceCensus.CensusTable.tile moveAndRange 4544 32 (by kernel_check_true)

private theorem tile71_1 : Holds moveAndRange 4576 4608 :=
  @SpaceCensus.CensusTable.tile moveAndRange 4576 32 (by kernel_check_true)

theorem movesRange71 : Holds moveAndRange 4544 4608 :=
  (SpaceCensus.CensusTable.join tile71_0 tile71_1)

end Levine.RankThreeLowCharts.Chart0
