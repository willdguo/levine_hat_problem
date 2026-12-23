import Levine.RankThreeLowCharts.Chart9SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart9
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile8_0 : Holds moveAndRange 12052 12084 :=
  @SpaceCensus.CensusTable.tile moveAndRange 12052 32 (by kernel_check_true)

private theorem tile8_1 : Holds moveAndRange 12084 12116 :=
  @SpaceCensus.CensusTable.tile moveAndRange 12084 32 (by kernel_check_true)

theorem movesRange8 : Holds moveAndRange 12052 12116 :=
  (SpaceCensus.CensusTable.join tile8_0 tile8_1)

private theorem tile9_0 : Holds moveAndRange 12116 12148 :=
  @SpaceCensus.CensusTable.tile moveAndRange 12116 32 (by kernel_check_true)

private theorem tile9_1 : Holds moveAndRange 12148 12180 :=
  @SpaceCensus.CensusTable.tile moveAndRange 12148 32 (by kernel_check_true)

theorem movesRange9 : Holds moveAndRange 12116 12180 :=
  (SpaceCensus.CensusTable.join tile9_0 tile9_1)

private theorem tile10_0 : Holds moveAndRange 12180 12212 :=
  @SpaceCensus.CensusTable.tile moveAndRange 12180 32 (by kernel_check_true)

private theorem tile10_1 : Holds moveAndRange 12212 12244 :=
  @SpaceCensus.CensusTable.tile moveAndRange 12212 32 (by kernel_check_true)

theorem movesRange10 : Holds moveAndRange 12180 12244 :=
  (SpaceCensus.CensusTable.join tile10_0 tile10_1)

private theorem tile11_0 : Holds moveAndRange 12244 12276 :=
  @SpaceCensus.CensusTable.tile moveAndRange 12244 32 (by kernel_check_true)

private theorem tile11_1 : Holds moveAndRange 12276 12308 :=
  @SpaceCensus.CensusTable.tile moveAndRange 12276 32 (by kernel_check_true)

theorem movesRange11 : Holds moveAndRange 12244 12308 :=
  (SpaceCensus.CensusTable.join tile11_0 tile11_1)

end Levine.RankThreeLowCharts.Chart9
