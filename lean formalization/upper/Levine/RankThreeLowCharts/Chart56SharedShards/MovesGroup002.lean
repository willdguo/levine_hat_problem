import Levine.RankThreeLowCharts.Chart56SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart56
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile8_0 : Holds moveAndRange 25645 25677 :=
  @SpaceCensus.CensusTable.tile moveAndRange 25645 32 (by kernel_check_true)

private theorem tile8_1 : Holds moveAndRange 25677 25709 :=
  @SpaceCensus.CensusTable.tile moveAndRange 25677 32 (by kernel_check_true)

theorem movesRange8 : Holds moveAndRange 25645 25709 :=
  (SpaceCensus.CensusTable.join tile8_0 tile8_1)

private theorem tile9_0 : Holds moveAndRange 25709 25741 :=
  @SpaceCensus.CensusTable.tile moveAndRange 25709 32 (by kernel_check_true)

private theorem tile9_1 : Holds moveAndRange 25741 25773 :=
  @SpaceCensus.CensusTable.tile moveAndRange 25741 32 (by kernel_check_true)

theorem movesRange9 : Holds moveAndRange 25709 25773 :=
  (SpaceCensus.CensusTable.join tile9_0 tile9_1)

private theorem tile10_0 : Holds moveAndRange 25773 25805 :=
  @SpaceCensus.CensusTable.tile moveAndRange 25773 32 (by kernel_check_true)

private theorem tile10_1 : Holds moveAndRange 25805 25837 :=
  @SpaceCensus.CensusTable.tile moveAndRange 25805 32 (by kernel_check_true)

theorem movesRange10 : Holds moveAndRange 25773 25837 :=
  (SpaceCensus.CensusTable.join tile10_0 tile10_1)

private theorem tile11_0 : Holds moveAndRange 25837 25869 :=
  @SpaceCensus.CensusTable.tile moveAndRange 25837 32 (by kernel_check_true)

private theorem tile11_1 : Holds moveAndRange 25869 25901 :=
  @SpaceCensus.CensusTable.tile moveAndRange 25869 32 (by kernel_check_true)

theorem movesRange11 : Holds moveAndRange 25837 25901 :=
  (SpaceCensus.CensusTable.join tile11_0 tile11_1)

end Levine.RankThreeLowCharts.Chart56
