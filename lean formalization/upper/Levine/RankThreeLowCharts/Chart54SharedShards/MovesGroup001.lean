import Levine.RankThreeLowCharts.Chart54SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart54
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 23064 23096 :=
  @SpaceCensus.CensusTable.tile moveAndRange 23064 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 23096 23128 :=
  @SpaceCensus.CensusTable.tile moveAndRange 23096 32 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 23064 23128 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

private theorem tile5_0 : Holds moveAndRange 23128 23160 :=
  @SpaceCensus.CensusTable.tile moveAndRange 23128 32 (by kernel_check_true)

private theorem tile5_1 : Holds moveAndRange 23160 23192 :=
  @SpaceCensus.CensusTable.tile moveAndRange 23160 32 (by kernel_check_true)

theorem movesRange5 : Holds moveAndRange 23128 23192 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

private theorem tile6_0 : Holds moveAndRange 23192 23224 :=
  @SpaceCensus.CensusTable.tile moveAndRange 23192 32 (by kernel_check_true)

private theorem tile6_1 : Holds moveAndRange 23224 23256 :=
  @SpaceCensus.CensusTable.tile moveAndRange 23224 32 (by kernel_check_true)

theorem movesRange6 : Holds moveAndRange 23192 23256 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

private theorem tile7_0 : Holds moveAndRange 23256 23288 :=
  @SpaceCensus.CensusTable.tile moveAndRange 23256 32 (by kernel_check_true)

private theorem tile7_1 : Holds moveAndRange 23288 23320 :=
  @SpaceCensus.CensusTable.tile moveAndRange 23288 32 (by kernel_check_true)

theorem movesRange7 : Holds moveAndRange 23256 23320 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

end Levine.RankThreeLowCharts.Chart54
