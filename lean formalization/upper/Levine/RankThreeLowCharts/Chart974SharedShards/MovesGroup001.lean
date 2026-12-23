import Levine.RankThreeLowCharts.Chart974SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart974
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 102176 102208 :=
  @SpaceCensus.CensusTable.tile moveAndRange 102176 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 102208 102240 :=
  @SpaceCensus.CensusTable.tile moveAndRange 102208 32 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 102176 102240 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

private theorem tile5_0 : Holds moveAndRange 102240 102272 :=
  @SpaceCensus.CensusTable.tile moveAndRange 102240 32 (by kernel_check_true)

private theorem tile5_1 : Holds moveAndRange 102272 102304 :=
  @SpaceCensus.CensusTable.tile moveAndRange 102272 32 (by kernel_check_true)

theorem movesRange5 : Holds moveAndRange 102240 102304 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

private theorem tile6_0 : Holds moveAndRange 102304 102336 :=
  @SpaceCensus.CensusTable.tile moveAndRange 102304 32 (by kernel_check_true)

private theorem tile6_1 : Holds moveAndRange 102336 102368 :=
  @SpaceCensus.CensusTable.tile moveAndRange 102336 32 (by kernel_check_true)

theorem movesRange6 : Holds moveAndRange 102304 102368 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

private theorem tile7_0 : Holds moveAndRange 102368 102400 :=
  @SpaceCensus.CensusTable.tile moveAndRange 102368 32 (by kernel_check_true)

private theorem tile7_1 : Holds moveAndRange 102400 102432 :=
  @SpaceCensus.CensusTable.tile moveAndRange 102400 32 (by kernel_check_true)

theorem movesRange7 : Holds moveAndRange 102368 102432 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

end Levine.RankThreeLowCharts.Chart974
