import Levine.RankThreeLowCharts.Chart571SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart571
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 84677 84709 :=
  @SpaceCensus.CensusTable.tile moveAndRange 84677 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 84709 84741 :=
  @SpaceCensus.CensusTable.tile moveAndRange 84709 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 84677 84741 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

private theorem tile1_0 : Holds moveAndRange 84741 84773 :=
  @SpaceCensus.CensusTable.tile moveAndRange 84741 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 84773 84805 :=
  @SpaceCensus.CensusTable.tile moveAndRange 84773 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 84741 84805 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

private theorem tile2_0 : Holds moveAndRange 84805 84837 :=
  @SpaceCensus.CensusTable.tile moveAndRange 84805 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 84837 84869 :=
  @SpaceCensus.CensusTable.tile moveAndRange 84837 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 84805 84869 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

private theorem tile3_0 : Holds moveAndRange 84869 84901 :=
  @SpaceCensus.CensusTable.tile moveAndRange 84869 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 84901 84933 :=
  @SpaceCensus.CensusTable.tile moveAndRange 84901 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 84869 84933 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart571
