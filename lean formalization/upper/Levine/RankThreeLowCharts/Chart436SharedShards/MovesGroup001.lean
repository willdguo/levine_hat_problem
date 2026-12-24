import Levine.RankThreeLowCharts.Chart436SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart436
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 70642 70674 :=
  @SpaceCensus.CensusTable.tile moveAndRange 70642 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 70674 70706 :=
  @SpaceCensus.CensusTable.tile moveAndRange 70674 32 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 70642 70706 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

private theorem tile5_0 : Holds moveAndRange 70706 70738 :=
  @SpaceCensus.CensusTable.tile moveAndRange 70706 32 (by kernel_check_true)

private theorem tile5_1 : Holds moveAndRange 70738 70770 :=
  @SpaceCensus.CensusTable.tile moveAndRange 70738 32 (by kernel_check_true)

theorem movesRange5 : Holds moveAndRange 70706 70770 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

private theorem tile6_0 : Holds moveAndRange 70770 70802 :=
  @SpaceCensus.CensusTable.tile moveAndRange 70770 32 (by kernel_check_true)

private theorem tile6_1 : Holds moveAndRange 70802 70834 :=
  @SpaceCensus.CensusTable.tile moveAndRange 70802 32 (by kernel_check_true)

theorem movesRange6 : Holds moveAndRange 70770 70834 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

private theorem tile7_0 : Holds moveAndRange 70834 70866 :=
  @SpaceCensus.CensusTable.tile moveAndRange 70834 32 (by kernel_check_true)

private theorem tile7_1 : Holds moveAndRange 70866 70898 :=
  @SpaceCensus.CensusTable.tile moveAndRange 70866 32 (by kernel_check_true)

theorem movesRange7 : Holds moveAndRange 70834 70898 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

end Levine.RankThreeLowCharts.Chart436
