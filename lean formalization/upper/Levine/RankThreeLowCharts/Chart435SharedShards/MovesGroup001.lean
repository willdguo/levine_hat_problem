import Levine.RankThreeLowCharts.Chart435SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart435
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 69722 69754 :=
  @SpaceCensus.CensusTable.tile moveAndRange 69722 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 69754 69786 :=
  @SpaceCensus.CensusTable.tile moveAndRange 69754 32 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 69722 69786 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

private theorem tile5_0 : Holds moveAndRange 69786 69818 :=
  @SpaceCensus.CensusTable.tile moveAndRange 69786 32 (by kernel_check_true)

private theorem tile5_1 : Holds moveAndRange 69818 69850 :=
  @SpaceCensus.CensusTable.tile moveAndRange 69818 32 (by kernel_check_true)

theorem movesRange5 : Holds moveAndRange 69786 69850 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

private theorem tile6_0 : Holds moveAndRange 69850 69882 :=
  @SpaceCensus.CensusTable.tile moveAndRange 69850 32 (by kernel_check_true)

private theorem tile6_1 : Holds moveAndRange 69882 69914 :=
  @SpaceCensus.CensusTable.tile moveAndRange 69882 32 (by kernel_check_true)

theorem movesRange6 : Holds moveAndRange 69850 69914 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

private theorem tile7_0 : Holds moveAndRange 69914 69946 :=
  @SpaceCensus.CensusTable.tile moveAndRange 69914 32 (by kernel_check_true)

private theorem tile7_1 : Holds moveAndRange 69946 69978 :=
  @SpaceCensus.CensusTable.tile moveAndRange 69946 32 (by kernel_check_true)

theorem movesRange7 : Holds moveAndRange 69914 69978 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

end Levine.RankThreeLowCharts.Chart435
