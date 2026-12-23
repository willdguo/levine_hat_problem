import Levine.RankThreeLowCharts.Chart372SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart372
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 64623 64655 :=
  @SpaceCensus.CensusTable.tile moveAndRange 64623 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 64655 64687 :=
  @SpaceCensus.CensusTable.tile moveAndRange 64655 32 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 64623 64687 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

private theorem tile5_0 : Holds moveAndRange 64687 64719 :=
  @SpaceCensus.CensusTable.tile moveAndRange 64687 32 (by kernel_check_true)

private theorem tile5_1 : Holds moveAndRange 64719 64751 :=
  @SpaceCensus.CensusTable.tile moveAndRange 64719 32 (by kernel_check_true)

theorem movesRange5 : Holds moveAndRange 64687 64751 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

private theorem tile6_0 : Holds moveAndRange 64751 64783 :=
  @SpaceCensus.CensusTable.tile moveAndRange 64751 32 (by kernel_check_true)

private theorem tile6_1 : Holds moveAndRange 64783 64815 :=
  @SpaceCensus.CensusTable.tile moveAndRange 64783 32 (by kernel_check_true)

theorem movesRange6 : Holds moveAndRange 64751 64815 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

private theorem tile7_0 : Holds moveAndRange 64815 64847 :=
  @SpaceCensus.CensusTable.tile moveAndRange 64815 32 (by kernel_check_true)

private theorem tile7_1 : Holds moveAndRange 64847 64879 :=
  @SpaceCensus.CensusTable.tile moveAndRange 64847 32 (by kernel_check_true)

theorem movesRange7 : Holds moveAndRange 64815 64879 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

end Levine.RankThreeLowCharts.Chart372
