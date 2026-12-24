import Levine.RankThreeLowCharts.Chart0SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart0
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile20_0 : Holds moveAndRange 1280 1312 :=
  @SpaceCensus.CensusTable.tile moveAndRange 1280 32 (by kernel_check_true)

private theorem tile20_1 : Holds moveAndRange 1312 1344 :=
  @SpaceCensus.CensusTable.tile moveAndRange 1312 32 (by kernel_check_true)

theorem movesRange20 : Holds moveAndRange 1280 1344 :=
  (SpaceCensus.CensusTable.join tile20_0 tile20_1)

private theorem tile21_0 : Holds moveAndRange 1344 1376 :=
  @SpaceCensus.CensusTable.tile moveAndRange 1344 32 (by kernel_check_true)

private theorem tile21_1 : Holds moveAndRange 1376 1408 :=
  @SpaceCensus.CensusTable.tile moveAndRange 1376 32 (by kernel_check_true)

theorem movesRange21 : Holds moveAndRange 1344 1408 :=
  (SpaceCensus.CensusTable.join tile21_0 tile21_1)

private theorem tile22_0 : Holds moveAndRange 1408 1440 :=
  @SpaceCensus.CensusTable.tile moveAndRange 1408 32 (by kernel_check_true)

private theorem tile22_1 : Holds moveAndRange 1440 1472 :=
  @SpaceCensus.CensusTable.tile moveAndRange 1440 32 (by kernel_check_true)

theorem movesRange22 : Holds moveAndRange 1408 1472 :=
  (SpaceCensus.CensusTable.join tile22_0 tile22_1)

private theorem tile23_0 : Holds moveAndRange 1472 1504 :=
  @SpaceCensus.CensusTable.tile moveAndRange 1472 32 (by kernel_check_true)

private theorem tile23_1 : Holds moveAndRange 1504 1536 :=
  @SpaceCensus.CensusTable.tile moveAndRange 1504 32 (by kernel_check_true)

theorem movesRange23 : Holds moveAndRange 1472 1536 :=
  (SpaceCensus.CensusTable.join tile23_0 tile23_1)

end Levine.RankThreeLowCharts.Chart0
