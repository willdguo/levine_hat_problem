import Levine.RankThreeLowCharts.Chart114SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart114
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile8_0 : Holds moveAndRange 34861 34893 :=
  @SpaceCensus.CensusTable.tile moveAndRange 34861 32 (by kernel_check_true)

private theorem tile8_1 : Holds moveAndRange 34893 34925 :=
  @SpaceCensus.CensusTable.tile moveAndRange 34893 32 (by kernel_check_true)

theorem movesRange8 : Holds moveAndRange 34861 34925 :=
  (SpaceCensus.CensusTable.join tile8_0 tile8_1)

private theorem tile9_0 : Holds moveAndRange 34925 34957 :=
  @SpaceCensus.CensusTable.tile moveAndRange 34925 32 (by kernel_check_true)

private theorem tile9_1 : Holds moveAndRange 34957 34989 :=
  @SpaceCensus.CensusTable.tile moveAndRange 34957 32 (by kernel_check_true)

theorem movesRange9 : Holds moveAndRange 34925 34989 :=
  (SpaceCensus.CensusTable.join tile9_0 tile9_1)

private theorem tile10_0 : Holds moveAndRange 34989 35021 :=
  @SpaceCensus.CensusTable.tile moveAndRange 34989 32 (by kernel_check_true)

private theorem tile10_1 : Holds moveAndRange 35021 35053 :=
  @SpaceCensus.CensusTable.tile moveAndRange 35021 32 (by kernel_check_true)

theorem movesRange10 : Holds moveAndRange 34989 35053 :=
  (SpaceCensus.CensusTable.join tile10_0 tile10_1)

private theorem tile11_0 : Holds moveAndRange 35053 35085 :=
  @SpaceCensus.CensusTable.tile moveAndRange 35053 32 (by kernel_check_true)

private theorem tile11_1 : Holds moveAndRange 35085 35117 :=
  @SpaceCensus.CensusTable.tile moveAndRange 35085 32 (by kernel_check_true)

theorem movesRange11 : Holds moveAndRange 35053 35117 :=
  (SpaceCensus.CensusTable.join tile11_0 tile11_1)

end Levine.RankThreeLowCharts.Chart114
