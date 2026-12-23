import Levine.RankThreeLowCharts.Chart781SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart781
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile8_0 : Holds moveAndRange 95771 95803 :=
  @SpaceCensus.CensusTable.tile moveAndRange 95771 32 (by kernel_check_true)

private theorem tile8_1 : Holds moveAndRange 95803 95835 :=
  @SpaceCensus.CensusTable.tile moveAndRange 95803 32 (by kernel_check_true)

theorem movesRange8 : Holds moveAndRange 95771 95835 :=
  (SpaceCensus.CensusTable.join tile8_0 tile8_1)

private theorem tile9_0 : Holds moveAndRange 95835 95867 :=
  @SpaceCensus.CensusTable.tile moveAndRange 95835 32 (by kernel_check_true)

private theorem tile9_1 : Holds moveAndRange 95867 95899 :=
  @SpaceCensus.CensusTable.tile moveAndRange 95867 32 (by kernel_check_true)

theorem movesRange9 : Holds moveAndRange 95835 95899 :=
  (SpaceCensus.CensusTable.join tile9_0 tile9_1)

private theorem tile10_0 : Holds moveAndRange 95899 95931 :=
  @SpaceCensus.CensusTable.tile moveAndRange 95899 32 (by kernel_check_true)

private theorem tile10_1 : Holds moveAndRange 95931 95963 :=
  @SpaceCensus.CensusTable.tile moveAndRange 95931 32 (by kernel_check_true)

theorem movesRange10 : Holds moveAndRange 95899 95963 :=
  (SpaceCensus.CensusTable.join tile10_0 tile10_1)

private theorem tile11_0 : Holds moveAndRange 95963 95995 :=
  @SpaceCensus.CensusTable.tile moveAndRange 95963 32 (by kernel_check_true)

private theorem tile11_1 : Holds moveAndRange 95995 96027 :=
  @SpaceCensus.CensusTable.tile moveAndRange 95995 32 (by kernel_check_true)

theorem movesRange11 : Holds moveAndRange 95963 96027 :=
  (SpaceCensus.CensusTable.join tile11_0 tile11_1)

end Levine.RankThreeLowCharts.Chart781
