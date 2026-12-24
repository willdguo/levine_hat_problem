import Levine.RankThreeLowCharts.Chart0SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart0
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile40_0 : Holds moveAndRange 2560 2592 :=
  @SpaceCensus.CensusTable.tile moveAndRange 2560 32 (by kernel_check_true)

private theorem tile40_1 : Holds moveAndRange 2592 2624 :=
  @SpaceCensus.CensusTable.tile moveAndRange 2592 32 (by kernel_check_true)

theorem movesRange40 : Holds moveAndRange 2560 2624 :=
  (SpaceCensus.CensusTable.join tile40_0 tile40_1)

private theorem tile41_0 : Holds moveAndRange 2624 2656 :=
  @SpaceCensus.CensusTable.tile moveAndRange 2624 32 (by kernel_check_true)

private theorem tile41_1 : Holds moveAndRange 2656 2688 :=
  @SpaceCensus.CensusTable.tile moveAndRange 2656 32 (by kernel_check_true)

theorem movesRange41 : Holds moveAndRange 2624 2688 :=
  (SpaceCensus.CensusTable.join tile41_0 tile41_1)

private theorem tile42_0 : Holds moveAndRange 2688 2720 :=
  @SpaceCensus.CensusTable.tile moveAndRange 2688 32 (by kernel_check_true)

private theorem tile42_1 : Holds moveAndRange 2720 2752 :=
  @SpaceCensus.CensusTable.tile moveAndRange 2720 32 (by kernel_check_true)

theorem movesRange42 : Holds moveAndRange 2688 2752 :=
  (SpaceCensus.CensusTable.join tile42_0 tile42_1)

private theorem tile43_0 : Holds moveAndRange 2752 2784 :=
  @SpaceCensus.CensusTable.tile moveAndRange 2752 32 (by kernel_check_true)

private theorem tile43_1 : Holds moveAndRange 2784 2816 :=
  @SpaceCensus.CensusTable.tile moveAndRange 2784 32 (by kernel_check_true)

theorem movesRange43 : Holds moveAndRange 2752 2816 :=
  (SpaceCensus.CensusTable.join tile43_0 tile43_1)

end Levine.RankThreeLowCharts.Chart0
