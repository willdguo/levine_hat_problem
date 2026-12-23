import Levine.RankThreeLowCharts.Chart114SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart114
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile20_0 : Holds moveAndRange 35629 35661 :=
  @SpaceCensus.CensusTable.tile moveAndRange 35629 32 (by kernel_check_true)

private theorem tile20_1 : Holds moveAndRange 35661 35693 :=
  @SpaceCensus.CensusTable.tile moveAndRange 35661 32 (by kernel_check_true)

theorem movesRange20 : Holds moveAndRange 35629 35693 :=
  (SpaceCensus.CensusTable.join tile20_0 tile20_1)

private theorem tile21_0 : Holds moveAndRange 35693 35725 :=
  @SpaceCensus.CensusTable.tile moveAndRange 35693 32 (by kernel_check_true)

private theorem tile21_1 : Holds moveAndRange 35725 35757 :=
  @SpaceCensus.CensusTable.tile moveAndRange 35725 32 (by kernel_check_true)

theorem movesRange21 : Holds moveAndRange 35693 35757 :=
  (SpaceCensus.CensusTable.join tile21_0 tile21_1)

private theorem tile22_0 : Holds moveAndRange 35757 35789 :=
  @SpaceCensus.CensusTable.tile moveAndRange 35757 32 (by kernel_check_true)

private theorem tile22_1 : Holds moveAndRange 35789 35821 :=
  @SpaceCensus.CensusTable.tile moveAndRange 35789 32 (by kernel_check_true)

theorem movesRange22 : Holds moveAndRange 35757 35821 :=
  (SpaceCensus.CensusTable.join tile22_0 tile22_1)

private theorem tile23_0 : Holds moveAndRange 35821 35853 :=
  @SpaceCensus.CensusTable.tile moveAndRange 35821 32 (by kernel_check_true)

private theorem tile23_1 : Holds moveAndRange 35853 35885 :=
  @SpaceCensus.CensusTable.tile moveAndRange 35853 32 (by kernel_check_true)

theorem movesRange23 : Holds moveAndRange 35821 35885 :=
  (SpaceCensus.CensusTable.join tile23_0 tile23_1)

end Levine.RankThreeLowCharts.Chart114
