import Levine.RankThreeLowCharts.Chart78SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart78
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 28937 28969 :=
  @SpaceCensus.CensusTable.tile moveAndRange 28937 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 28969 29001 :=
  @SpaceCensus.CensusTable.tile moveAndRange 28969 32 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 28937 29001 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

private theorem tile5_0 : Holds moveAndRange 29001 29033 :=
  @SpaceCensus.CensusTable.tile moveAndRange 29001 32 (by kernel_check_true)

private theorem tile5_1 : Holds moveAndRange 29033 29065 :=
  @SpaceCensus.CensusTable.tile moveAndRange 29033 32 (by kernel_check_true)

theorem movesRange5 : Holds moveAndRange 29001 29065 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

private theorem tile6_0 : Holds moveAndRange 29065 29097 :=
  @SpaceCensus.CensusTable.tile moveAndRange 29065 32 (by kernel_check_true)

private theorem tile6_1 : Holds moveAndRange 29097 29129 :=
  @SpaceCensus.CensusTable.tile moveAndRange 29097 32 (by kernel_check_true)

theorem movesRange6 : Holds moveAndRange 29065 29129 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

private theorem tile7_0 : Holds moveAndRange 29129 29161 :=
  @SpaceCensus.CensusTable.tile moveAndRange 29129 32 (by kernel_check_true)

private theorem tile7_1 : Holds moveAndRange 29161 29193 :=
  @SpaceCensus.CensusTable.tile moveAndRange 29161 32 (by kernel_check_true)

theorem movesRange7 : Holds moveAndRange 29129 29193 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

end Levine.RankThreeLowCharts.Chart78
