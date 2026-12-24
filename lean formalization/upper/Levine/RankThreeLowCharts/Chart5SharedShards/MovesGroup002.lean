import Levine.RankThreeLowCharts.Chart5SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart5
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile8_0 : Holds moveAndRange 10076 10108 :=
  @SpaceCensus.CensusTable.tile moveAndRange 10076 32 (by kernel_check_true)

private theorem tile8_1 : Holds moveAndRange 10108 10140 :=
  @SpaceCensus.CensusTable.tile moveAndRange 10108 32 (by kernel_check_true)

theorem movesRange8 : Holds moveAndRange 10076 10140 :=
  (SpaceCensus.CensusTable.join tile8_0 tile8_1)

private theorem tile9_0 : Holds moveAndRange 10140 10172 :=
  @SpaceCensus.CensusTable.tile moveAndRange 10140 32 (by kernel_check_true)

private theorem tile9_1 : Holds moveAndRange 10172 10204 :=
  @SpaceCensus.CensusTable.tile moveAndRange 10172 32 (by kernel_check_true)

theorem movesRange9 : Holds moveAndRange 10140 10204 :=
  (SpaceCensus.CensusTable.join tile9_0 tile9_1)

private theorem tile10_0 : Holds moveAndRange 10204 10236 :=
  @SpaceCensus.CensusTable.tile moveAndRange 10204 32 (by kernel_check_true)

private theorem tile10_1 : Holds moveAndRange 10236 10268 :=
  @SpaceCensus.CensusTable.tile moveAndRange 10236 32 (by kernel_check_true)

theorem movesRange10 : Holds moveAndRange 10204 10268 :=
  (SpaceCensus.CensusTable.join tile10_0 tile10_1)

private theorem tile11_0 : Holds moveAndRange 10268 10300 :=
  @SpaceCensus.CensusTable.tile moveAndRange 10268 32 (by kernel_check_true)

private theorem tile11_1 : Holds moveAndRange 10300 10332 :=
  @SpaceCensus.CensusTable.tile moveAndRange 10300 32 (by kernel_check_true)

theorem movesRange11 : Holds moveAndRange 10268 10332 :=
  (SpaceCensus.CensusTable.join tile11_0 tile11_1)

end Levine.RankThreeLowCharts.Chart5
