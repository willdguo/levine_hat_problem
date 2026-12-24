import Levine.RankThreeLowCharts.Chart0SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart0
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile84_0 : Holds moveAndRange 5376 5408 :=
  @SpaceCensus.CensusTable.tile moveAndRange 5376 32 (by kernel_check_true)

private theorem tile84_1 : Holds moveAndRange 5408 5440 :=
  @SpaceCensus.CensusTable.tile moveAndRange 5408 32 (by kernel_check_true)

theorem movesRange84 : Holds moveAndRange 5376 5440 :=
  (SpaceCensus.CensusTable.join tile84_0 tile84_1)

private theorem tile85_0 : Holds moveAndRange 5440 5472 :=
  @SpaceCensus.CensusTable.tile moveAndRange 5440 32 (by kernel_check_true)

private theorem tile85_1 : Holds moveAndRange 5472 5504 :=
  @SpaceCensus.CensusTable.tile moveAndRange 5472 32 (by kernel_check_true)

theorem movesRange85 : Holds moveAndRange 5440 5504 :=
  (SpaceCensus.CensusTable.join tile85_0 tile85_1)

private theorem tile86_0 : Holds moveAndRange 5504 5536 :=
  @SpaceCensus.CensusTable.tile moveAndRange 5504 32 (by kernel_check_true)

private theorem tile86_1 : Holds moveAndRange 5536 5568 :=
  @SpaceCensus.CensusTable.tile moveAndRange 5536 32 (by kernel_check_true)

theorem movesRange86 : Holds moveAndRange 5504 5568 :=
  (SpaceCensus.CensusTable.join tile86_0 tile86_1)

private theorem tile87_0 : Holds moveAndRange 5568 5600 :=
  @SpaceCensus.CensusTable.tile moveAndRange 5568 32 (by kernel_check_true)

private theorem tile87_1 : Holds moveAndRange 5600 5632 :=
  @SpaceCensus.CensusTable.tile moveAndRange 5600 32 (by kernel_check_true)

theorem movesRange87 : Holds moveAndRange 5568 5632 :=
  (SpaceCensus.CensusTable.join tile87_0 tile87_1)

end Levine.RankThreeLowCharts.Chart0
