import Levine.RankThreeLowCharts.Chart9SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart9
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile16_0 : Holds moveAndRange 12564 12596 :=
  @SpaceCensus.CensusTable.tile moveAndRange 12564 32 (by kernel_check_true)

private theorem tile16_1 : Holds moveAndRange 12596 12628 :=
  @SpaceCensus.CensusTable.tile moveAndRange 12596 32 (by kernel_check_true)

theorem movesRange16 : Holds moveAndRange 12564 12628 :=
  (SpaceCensus.CensusTable.join tile16_0 tile16_1)

private theorem tile17_0 : Holds moveAndRange 12628 12660 :=
  @SpaceCensus.CensusTable.tile moveAndRange 12628 32 (by kernel_check_true)

private theorem tile17_1 : Holds moveAndRange 12660 12692 :=
  @SpaceCensus.CensusTable.tile moveAndRange 12660 32 (by kernel_check_true)

theorem movesRange17 : Holds moveAndRange 12628 12692 :=
  (SpaceCensus.CensusTable.join tile17_0 tile17_1)

private theorem tile18_0 : Holds moveAndRange 12692 12724 :=
  @SpaceCensus.CensusTable.tile moveAndRange 12692 32 (by kernel_check_true)

private theorem tile18_1 : Holds moveAndRange 12724 12756 :=
  @SpaceCensus.CensusTable.tile moveAndRange 12724 32 (by kernel_check_true)

theorem movesRange18 : Holds moveAndRange 12692 12756 :=
  (SpaceCensus.CensusTable.join tile18_0 tile18_1)

private theorem tile19_0 : Holds moveAndRange 12756 12788 :=
  @SpaceCensus.CensusTable.tile moveAndRange 12756 32 (by kernel_check_true)

private theorem tile19_1 : Holds moveAndRange 12788 12811 :=
  @SpaceCensus.CensusTable.tile moveAndRange 12788 23 (by kernel_check_true)

theorem movesRange19 : Holds moveAndRange 12756 12811 :=
  (SpaceCensus.CensusTable.join tile19_0 tile19_1)

end Levine.RankThreeLowCharts.Chart9
