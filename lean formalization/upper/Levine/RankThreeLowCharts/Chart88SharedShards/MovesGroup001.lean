import Levine.RankThreeLowCharts.Chart88SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart88
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 31179 31211 :=
  @SpaceCensus.CensusTable.tile moveAndRange 31179 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 31211 31243 :=
  @SpaceCensus.CensusTable.tile moveAndRange 31211 32 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 31179 31243 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

private theorem tile5_0 : Holds moveAndRange 31243 31275 :=
  @SpaceCensus.CensusTable.tile moveAndRange 31243 32 (by kernel_check_true)

private theorem tile5_1 : Holds moveAndRange 31275 31307 :=
  @SpaceCensus.CensusTable.tile moveAndRange 31275 32 (by kernel_check_true)

theorem movesRange5 : Holds moveAndRange 31243 31307 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

private theorem tile6_0 : Holds moveAndRange 31307 31339 :=
  @SpaceCensus.CensusTable.tile moveAndRange 31307 32 (by kernel_check_true)

private theorem tile6_1 : Holds moveAndRange 31339 31371 :=
  @SpaceCensus.CensusTable.tile moveAndRange 31339 32 (by kernel_check_true)

theorem movesRange6 : Holds moveAndRange 31307 31371 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

private theorem tile7_0 : Holds moveAndRange 31371 31403 :=
  @SpaceCensus.CensusTable.tile moveAndRange 31371 32 (by kernel_check_true)

private theorem tile7_1 : Holds moveAndRange 31403 31435 :=
  @SpaceCensus.CensusTable.tile moveAndRange 31403 32 (by kernel_check_true)

theorem movesRange7 : Holds moveAndRange 31371 31435 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

end Levine.RankThreeLowCharts.Chart88
