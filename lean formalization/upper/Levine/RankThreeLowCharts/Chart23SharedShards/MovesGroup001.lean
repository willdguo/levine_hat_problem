import Levine.RankThreeLowCharts.Chart23SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart23
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 15048 15080 :=
  @SpaceCensus.CensusTable.tile moveAndRange 15048 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 15080 15112 :=
  @SpaceCensus.CensusTable.tile moveAndRange 15080 32 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 15048 15112 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

private theorem tile5_0 : Holds moveAndRange 15112 15144 :=
  @SpaceCensus.CensusTable.tile moveAndRange 15112 32 (by kernel_check_true)

private theorem tile5_1 : Holds moveAndRange 15144 15176 :=
  @SpaceCensus.CensusTable.tile moveAndRange 15144 32 (by kernel_check_true)

theorem movesRange5 : Holds moveAndRange 15112 15176 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

private theorem tile6_0 : Holds moveAndRange 15176 15208 :=
  @SpaceCensus.CensusTable.tile moveAndRange 15176 32 (by kernel_check_true)

private theorem tile6_1 : Holds moveAndRange 15208 15240 :=
  @SpaceCensus.CensusTable.tile moveAndRange 15208 32 (by kernel_check_true)

theorem movesRange6 : Holds moveAndRange 15176 15240 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

private theorem tile7_0 : Holds moveAndRange 15240 15272 :=
  @SpaceCensus.CensusTable.tile moveAndRange 15240 32 (by kernel_check_true)

private theorem tile7_1 : Holds moveAndRange 15272 15304 :=
  @SpaceCensus.CensusTable.tile moveAndRange 15272 32 (by kernel_check_true)

theorem movesRange7 : Holds moveAndRange 15240 15304 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

end Levine.RankThreeLowCharts.Chart23
