import Levine.RankThreeLowCharts.Chart0SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart0
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile64_0 : Holds moveAndRange 4096 4128 :=
  @SpaceCensus.CensusTable.tile moveAndRange 4096 32 (by kernel_check_true)

private theorem tile64_1 : Holds moveAndRange 4128 4160 :=
  @SpaceCensus.CensusTable.tile moveAndRange 4128 32 (by kernel_check_true)

theorem movesRange64 : Holds moveAndRange 4096 4160 :=
  (SpaceCensus.CensusTable.join tile64_0 tile64_1)

private theorem tile65_0 : Holds moveAndRange 4160 4192 :=
  @SpaceCensus.CensusTable.tile moveAndRange 4160 32 (by kernel_check_true)

private theorem tile65_1 : Holds moveAndRange 4192 4224 :=
  @SpaceCensus.CensusTable.tile moveAndRange 4192 32 (by kernel_check_true)

theorem movesRange65 : Holds moveAndRange 4160 4224 :=
  (SpaceCensus.CensusTable.join tile65_0 tile65_1)

private theorem tile66_0 : Holds moveAndRange 4224 4256 :=
  @SpaceCensus.CensusTable.tile moveAndRange 4224 32 (by kernel_check_true)

private theorem tile66_1 : Holds moveAndRange 4256 4288 :=
  @SpaceCensus.CensusTable.tile moveAndRange 4256 32 (by kernel_check_true)

theorem movesRange66 : Holds moveAndRange 4224 4288 :=
  (SpaceCensus.CensusTable.join tile66_0 tile66_1)

private theorem tile67_0 : Holds moveAndRange 4288 4320 :=
  @SpaceCensus.CensusTable.tile moveAndRange 4288 32 (by kernel_check_true)

private theorem tile67_1 : Holds moveAndRange 4320 4352 :=
  @SpaceCensus.CensusTable.tile moveAndRange 4320 32 (by kernel_check_true)

theorem movesRange67 : Holds moveAndRange 4288 4352 :=
  (SpaceCensus.CensusTable.join tile67_0 tile67_1)

end Levine.RankThreeLowCharts.Chart0
