import Levine.RankThreeLowCharts.Chart5SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart5
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile16_0 : Holds moveAndRange 10588 10620 :=
  @SpaceCensus.CensusTable.tile moveAndRange 10588 32 (by kernel_check_true)

private theorem tile16_1 : Holds moveAndRange 10620 10652 :=
  @SpaceCensus.CensusTable.tile moveAndRange 10620 32 (by kernel_check_true)

theorem movesRange16 : Holds moveAndRange 10588 10652 :=
  (SpaceCensus.CensusTable.join tile16_0 tile16_1)

private theorem tile17_0 : Holds moveAndRange 10652 10684 :=
  @SpaceCensus.CensusTable.tile moveAndRange 10652 32 (by kernel_check_true)

private theorem tile17_1 : Holds moveAndRange 10684 10716 :=
  @SpaceCensus.CensusTable.tile moveAndRange 10684 32 (by kernel_check_true)

theorem movesRange17 : Holds moveAndRange 10652 10716 :=
  (SpaceCensus.CensusTable.join tile17_0 tile17_1)

private theorem tile18_0 : Holds moveAndRange 10716 10748 :=
  @SpaceCensus.CensusTable.tile moveAndRange 10716 32 (by kernel_check_true)

private theorem tile18_1 : Holds moveAndRange 10748 10780 :=
  @SpaceCensus.CensusTable.tile moveAndRange 10748 32 (by kernel_check_true)

theorem movesRange18 : Holds moveAndRange 10716 10780 :=
  (SpaceCensus.CensusTable.join tile18_0 tile18_1)

private theorem tile19_0 : Holds moveAndRange 10780 10812 :=
  @SpaceCensus.CensusTable.tile moveAndRange 10780 32 (by kernel_check_true)

private theorem tile19_1 : Holds moveAndRange 10812 10844 :=
  @SpaceCensus.CensusTable.tile moveAndRange 10812 32 (by kernel_check_true)

theorem movesRange19 : Holds moveAndRange 10780 10844 :=
  (SpaceCensus.CensusTable.join tile19_0 tile19_1)

end Levine.RankThreeLowCharts.Chart5
