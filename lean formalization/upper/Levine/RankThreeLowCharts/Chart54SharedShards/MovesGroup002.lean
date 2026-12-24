import Levine.RankThreeLowCharts.Chart54SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart54
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile8_0 : Holds moveAndRange 23320 23352 :=
  @SpaceCensus.CensusTable.tile moveAndRange 23320 32 (by kernel_check_true)

private theorem tile8_1 : Holds moveAndRange 23352 23384 :=
  @SpaceCensus.CensusTable.tile moveAndRange 23352 32 (by kernel_check_true)

theorem movesRange8 : Holds moveAndRange 23320 23384 :=
  (SpaceCensus.CensusTable.join tile8_0 tile8_1)

private theorem tile9_0 : Holds moveAndRange 23384 23416 :=
  @SpaceCensus.CensusTable.tile moveAndRange 23384 32 (by kernel_check_true)

private theorem tile9_1 : Holds moveAndRange 23416 23448 :=
  @SpaceCensus.CensusTable.tile moveAndRange 23416 32 (by kernel_check_true)

theorem movesRange9 : Holds moveAndRange 23384 23448 :=
  (SpaceCensus.CensusTable.join tile9_0 tile9_1)

private theorem tile10_0 : Holds moveAndRange 23448 23480 :=
  @SpaceCensus.CensusTable.tile moveAndRange 23448 32 (by kernel_check_true)

private theorem tile10_1 : Holds moveAndRange 23480 23512 :=
  @SpaceCensus.CensusTable.tile moveAndRange 23480 32 (by kernel_check_true)

theorem movesRange10 : Holds moveAndRange 23448 23512 :=
  (SpaceCensus.CensusTable.join tile10_0 tile10_1)

private theorem tile11_0 : Holds moveAndRange 23512 23544 :=
  @SpaceCensus.CensusTable.tile moveAndRange 23512 32 (by kernel_check_true)

private theorem tile11_1 : Holds moveAndRange 23544 23576 :=
  @SpaceCensus.CensusTable.tile moveAndRange 23544 32 (by kernel_check_true)

theorem movesRange11 : Holds moveAndRange 23512 23576 :=
  (SpaceCensus.CensusTable.join tile11_0 tile11_1)

end Levine.RankThreeLowCharts.Chart54
