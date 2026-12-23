import Levine.RankThreeLowCharts.Chart53SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart53
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 21899 21931 :=
  @SpaceCensus.CensusTable.tile moveAndRange 21899 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 21931 21963 :=
  @SpaceCensus.CensusTable.tile moveAndRange 21931 32 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 21899 21963 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

private theorem tile5_0 : Holds moveAndRange 21963 21995 :=
  @SpaceCensus.CensusTable.tile moveAndRange 21963 32 (by kernel_check_true)

private theorem tile5_1 : Holds moveAndRange 21995 22027 :=
  @SpaceCensus.CensusTable.tile moveAndRange 21995 32 (by kernel_check_true)

theorem movesRange5 : Holds moveAndRange 21963 22027 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

private theorem tile6_0 : Holds moveAndRange 22027 22059 :=
  @SpaceCensus.CensusTable.tile moveAndRange 22027 32 (by kernel_check_true)

private theorem tile6_1 : Holds moveAndRange 22059 22091 :=
  @SpaceCensus.CensusTable.tile moveAndRange 22059 32 (by kernel_check_true)

theorem movesRange6 : Holds moveAndRange 22027 22091 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

private theorem tile7_0 : Holds moveAndRange 22091 22123 :=
  @SpaceCensus.CensusTable.tile moveAndRange 22091 32 (by kernel_check_true)

private theorem tile7_1 : Holds moveAndRange 22123 22155 :=
  @SpaceCensus.CensusTable.tile moveAndRange 22123 32 (by kernel_check_true)

theorem movesRange7 : Holds moveAndRange 22091 22155 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

end Levine.RankThreeLowCharts.Chart53
