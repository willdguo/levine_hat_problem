import Levine.RankThreeLowCharts.Chart120SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart120
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 37887 37919 :=
  @SpaceCensus.CensusTable.tile moveAndRange 37887 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 37919 37951 :=
  @SpaceCensus.CensusTable.tile moveAndRange 37919 32 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 37887 37951 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

private theorem tile5_0 : Holds moveAndRange 37951 37983 :=
  @SpaceCensus.CensusTable.tile moveAndRange 37951 32 (by kernel_check_true)

private theorem tile5_1 : Holds moveAndRange 37983 38015 :=
  @SpaceCensus.CensusTable.tile moveAndRange 37983 32 (by kernel_check_true)

theorem movesRange5 : Holds moveAndRange 37951 38015 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

private theorem tile6_0 : Holds moveAndRange 38015 38047 :=
  @SpaceCensus.CensusTable.tile moveAndRange 38015 32 (by kernel_check_true)

private theorem tile6_1 : Holds moveAndRange 38047 38079 :=
  @SpaceCensus.CensusTable.tile moveAndRange 38047 32 (by kernel_check_true)

theorem movesRange6 : Holds moveAndRange 38015 38079 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

private theorem tile7_0 : Holds moveAndRange 38079 38111 :=
  @SpaceCensus.CensusTable.tile moveAndRange 38079 32 (by kernel_check_true)

private theorem tile7_1 : Holds moveAndRange 38111 38143 :=
  @SpaceCensus.CensusTable.tile moveAndRange 38111 32 (by kernel_check_true)

theorem movesRange7 : Holds moveAndRange 38079 38143 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

end Levine.RankThreeLowCharts.Chart120
