import Levine.RankThreeLowCharts.Chart53SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart53
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile16_0 : Holds moveAndRange 22667 22699 :=
  @SpaceCensus.CensusTable.tile moveAndRange 22667 32 (by kernel_check_true)

private theorem tile16_1 : Holds moveAndRange 22699 22731 :=
  @SpaceCensus.CensusTable.tile moveAndRange 22699 32 (by kernel_check_true)

theorem movesRange16 : Holds moveAndRange 22667 22731 :=
  (SpaceCensus.CensusTable.join tile16_0 tile16_1)

private theorem tile17_0 : Holds moveAndRange 22731 22763 :=
  @SpaceCensus.CensusTable.tile moveAndRange 22731 32 (by kernel_check_true)

private theorem tile17_1 : Holds moveAndRange 22763 22795 :=
  @SpaceCensus.CensusTable.tile moveAndRange 22763 32 (by kernel_check_true)

theorem movesRange17 : Holds moveAndRange 22731 22795 :=
  (SpaceCensus.CensusTable.join tile17_0 tile17_1)

private theorem tile18_0 : Holds moveAndRange 22795 22808 :=
  @SpaceCensus.CensusTable.tile moveAndRange 22795 13 (by kernel_check_true)

theorem movesRange18 : Holds moveAndRange 22795 22808 :=
  tile18_0

end Levine.RankThreeLowCharts.Chart53
