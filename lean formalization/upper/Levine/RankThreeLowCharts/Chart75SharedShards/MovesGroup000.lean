import Levine.RankThreeLowCharts.Chart75SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart75
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 27755 27787 :=
  @SpaceCensus.CensusTable.tile moveAndRange 27755 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 27787 27819 :=
  @SpaceCensus.CensusTable.tile moveAndRange 27787 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 27755 27819 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

private theorem tile1_0 : Holds moveAndRange 27819 27851 :=
  @SpaceCensus.CensusTable.tile moveAndRange 27819 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 27851 27883 :=
  @SpaceCensus.CensusTable.tile moveAndRange 27851 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 27819 27883 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

private theorem tile2_0 : Holds moveAndRange 27883 27915 :=
  @SpaceCensus.CensusTable.tile moveAndRange 27883 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 27915 27947 :=
  @SpaceCensus.CensusTable.tile moveAndRange 27915 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 27883 27947 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

private theorem tile3_0 : Holds moveAndRange 27947 27979 :=
  @SpaceCensus.CensusTable.tile moveAndRange 27947 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 27979 28011 :=
  @SpaceCensus.CensusTable.tile moveAndRange 27979 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 27947 28011 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart75
