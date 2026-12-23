import Levine.RankThreeLowCharts.Chart524SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart524
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 82722 82754 :=
  @SpaceCensus.CensusTable.tile moveAndRange 82722 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 82754 82786 :=
  @SpaceCensus.CensusTable.tile moveAndRange 82754 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 82722 82786 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

private theorem tile1_0 : Holds moveAndRange 82786 82818 :=
  @SpaceCensus.CensusTable.tile moveAndRange 82786 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 82818 82850 :=
  @SpaceCensus.CensusTable.tile moveAndRange 82818 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 82786 82850 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

private theorem tile2_0 : Holds moveAndRange 82850 82882 :=
  @SpaceCensus.CensusTable.tile moveAndRange 82850 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 82882 82914 :=
  @SpaceCensus.CensusTable.tile moveAndRange 82882 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 82850 82914 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

private theorem tile3_0 : Holds moveAndRange 82914 82946 :=
  @SpaceCensus.CensusTable.tile moveAndRange 82914 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 82946 82978 :=
  @SpaceCensus.CensusTable.tile moveAndRange 82946 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 82914 82978 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart524
