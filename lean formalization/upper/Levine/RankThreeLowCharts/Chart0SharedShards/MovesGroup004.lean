import Levine.RankThreeLowCharts.Chart0SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart0
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile16_0 : Holds moveAndRange 1024 1056 :=
  @SpaceCensus.CensusTable.tile moveAndRange 1024 32 (by kernel_check_true)

private theorem tile16_1 : Holds moveAndRange 1056 1088 :=
  @SpaceCensus.CensusTable.tile moveAndRange 1056 32 (by kernel_check_true)

theorem movesRange16 : Holds moveAndRange 1024 1088 :=
  (SpaceCensus.CensusTable.join tile16_0 tile16_1)

private theorem tile17_0 : Holds moveAndRange 1088 1120 :=
  @SpaceCensus.CensusTable.tile moveAndRange 1088 32 (by kernel_check_true)

private theorem tile17_1 : Holds moveAndRange 1120 1152 :=
  @SpaceCensus.CensusTable.tile moveAndRange 1120 32 (by kernel_check_true)

theorem movesRange17 : Holds moveAndRange 1088 1152 :=
  (SpaceCensus.CensusTable.join tile17_0 tile17_1)

private theorem tile18_0 : Holds moveAndRange 1152 1184 :=
  @SpaceCensus.CensusTable.tile moveAndRange 1152 32 (by kernel_check_true)

private theorem tile18_1 : Holds moveAndRange 1184 1216 :=
  @SpaceCensus.CensusTable.tile moveAndRange 1184 32 (by kernel_check_true)

theorem movesRange18 : Holds moveAndRange 1152 1216 :=
  (SpaceCensus.CensusTable.join tile18_0 tile18_1)

private theorem tile19_0 : Holds moveAndRange 1216 1248 :=
  @SpaceCensus.CensusTable.tile moveAndRange 1216 32 (by kernel_check_true)

private theorem tile19_1 : Holds moveAndRange 1248 1280 :=
  @SpaceCensus.CensusTable.tile moveAndRange 1248 32 (by kernel_check_true)

theorem movesRange19 : Holds moveAndRange 1216 1280 :=
  (SpaceCensus.CensusTable.join tile19_0 tile19_1)

end Levine.RankThreeLowCharts.Chart0
