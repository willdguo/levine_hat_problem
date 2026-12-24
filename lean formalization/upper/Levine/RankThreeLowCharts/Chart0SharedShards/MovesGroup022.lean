import Levine.RankThreeLowCharts.Chart0SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart0
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile88_0 : Holds moveAndRange 5632 5664 :=
  @SpaceCensus.CensusTable.tile moveAndRange 5632 32 (by kernel_check_true)

private theorem tile88_1 : Holds moveAndRange 5664 5696 :=
  @SpaceCensus.CensusTable.tile moveAndRange 5664 32 (by kernel_check_true)

theorem movesRange88 : Holds moveAndRange 5632 5696 :=
  (SpaceCensus.CensusTable.join tile88_0 tile88_1)

private theorem tile89_0 : Holds moveAndRange 5696 5728 :=
  @SpaceCensus.CensusTable.tile moveAndRange 5696 32 (by kernel_check_true)

private theorem tile89_1 : Holds moveAndRange 5728 5760 :=
  @SpaceCensus.CensusTable.tile moveAndRange 5728 32 (by kernel_check_true)

theorem movesRange89 : Holds moveAndRange 5696 5760 :=
  (SpaceCensus.CensusTable.join tile89_0 tile89_1)

private theorem tile90_0 : Holds moveAndRange 5760 5792 :=
  @SpaceCensus.CensusTable.tile moveAndRange 5760 32 (by kernel_check_true)

private theorem tile90_1 : Holds moveAndRange 5792 5824 :=
  @SpaceCensus.CensusTable.tile moveAndRange 5792 32 (by kernel_check_true)

theorem movesRange90 : Holds moveAndRange 5760 5824 :=
  (SpaceCensus.CensusTable.join tile90_0 tile90_1)

private theorem tile91_0 : Holds moveAndRange 5824 5856 :=
  @SpaceCensus.CensusTable.tile moveAndRange 5824 32 (by kernel_check_true)

private theorem tile91_1 : Holds moveAndRange 5856 5888 :=
  @SpaceCensus.CensusTable.tile moveAndRange 5856 32 (by kernel_check_true)

theorem movesRange91 : Holds moveAndRange 5824 5888 :=
  (SpaceCensus.CensusTable.join tile91_0 tile91_1)

end Levine.RankThreeLowCharts.Chart0
