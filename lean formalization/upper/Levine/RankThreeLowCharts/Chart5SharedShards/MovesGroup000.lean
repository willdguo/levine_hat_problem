import Levine.RankThreeLowCharts.Chart5SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart5
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 9564 9596 :=
  @SpaceCensus.CensusTable.tile moveAndRange 9564 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 9596 9628 :=
  @SpaceCensus.CensusTable.tile moveAndRange 9596 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 9564 9628 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

private theorem tile1_0 : Holds moveAndRange 9628 9660 :=
  @SpaceCensus.CensusTable.tile moveAndRange 9628 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 9660 9692 :=
  @SpaceCensus.CensusTable.tile moveAndRange 9660 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 9628 9692 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

private theorem tile2_0 : Holds moveAndRange 9692 9724 :=
  @SpaceCensus.CensusTable.tile moveAndRange 9692 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 9724 9756 :=
  @SpaceCensus.CensusTable.tile moveAndRange 9724 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 9692 9756 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

private theorem tile3_0 : Holds moveAndRange 9756 9788 :=
  @SpaceCensus.CensusTable.tile moveAndRange 9756 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 9788 9820 :=
  @SpaceCensus.CensusTable.tile moveAndRange 9788 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 9756 9820 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart5
