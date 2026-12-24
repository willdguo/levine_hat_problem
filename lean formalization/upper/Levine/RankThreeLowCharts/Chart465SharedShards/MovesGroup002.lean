import Levine.RankThreeLowCharts.Chart465SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart465
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile8_0 : Holds moveAndRange 74805 74837 :=
  @SpaceCensus.CensusTable.tile moveAndRange 74805 32 (by kernel_check_true)

private theorem tile8_1 : Holds moveAndRange 74837 74869 :=
  @SpaceCensus.CensusTable.tile moveAndRange 74837 32 (by kernel_check_true)

theorem movesRange8 : Holds moveAndRange 74805 74869 :=
  (SpaceCensus.CensusTable.join tile8_0 tile8_1)

private theorem tile9_0 : Holds moveAndRange 74869 74901 :=
  @SpaceCensus.CensusTable.tile moveAndRange 74869 32 (by kernel_check_true)

private theorem tile9_1 : Holds moveAndRange 74901 74933 :=
  @SpaceCensus.CensusTable.tile moveAndRange 74901 32 (by kernel_check_true)

theorem movesRange9 : Holds moveAndRange 74869 74933 :=
  (SpaceCensus.CensusTable.join tile9_0 tile9_1)

private theorem tile10_0 : Holds moveAndRange 74933 74965 :=
  @SpaceCensus.CensusTable.tile moveAndRange 74933 32 (by kernel_check_true)

private theorem tile10_1 : Holds moveAndRange 74965 74997 :=
  @SpaceCensus.CensusTable.tile moveAndRange 74965 32 (by kernel_check_true)

theorem movesRange10 : Holds moveAndRange 74933 74997 :=
  (SpaceCensus.CensusTable.join tile10_0 tile10_1)

private theorem tile11_0 : Holds moveAndRange 74997 75029 :=
  @SpaceCensus.CensusTable.tile moveAndRange 74997 32 (by kernel_check_true)

private theorem tile11_1 : Holds moveAndRange 75029 75061 :=
  @SpaceCensus.CensusTable.tile moveAndRange 75029 32 (by kernel_check_true)

theorem movesRange11 : Holds moveAndRange 74997 75061 :=
  (SpaceCensus.CensusTable.join tile11_0 tile11_1)

end Levine.RankThreeLowCharts.Chart465
