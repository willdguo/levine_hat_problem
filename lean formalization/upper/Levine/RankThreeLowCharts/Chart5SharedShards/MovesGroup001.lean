import Levine.RankThreeLowCharts.Chart5SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart5
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 9820 9852 :=
  @SpaceCensus.CensusTable.tile moveAndRange 9820 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 9852 9884 :=
  @SpaceCensus.CensusTable.tile moveAndRange 9852 32 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 9820 9884 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

private theorem tile5_0 : Holds moveAndRange 9884 9916 :=
  @SpaceCensus.CensusTable.tile moveAndRange 9884 32 (by kernel_check_true)

private theorem tile5_1 : Holds moveAndRange 9916 9948 :=
  @SpaceCensus.CensusTable.tile moveAndRange 9916 32 (by kernel_check_true)

theorem movesRange5 : Holds moveAndRange 9884 9948 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

private theorem tile6_0 : Holds moveAndRange 9948 9980 :=
  @SpaceCensus.CensusTable.tile moveAndRange 9948 32 (by kernel_check_true)

private theorem tile6_1 : Holds moveAndRange 9980 10012 :=
  @SpaceCensus.CensusTable.tile moveAndRange 9980 32 (by kernel_check_true)

theorem movesRange6 : Holds moveAndRange 9948 10012 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

private theorem tile7_0 : Holds moveAndRange 10012 10044 :=
  @SpaceCensus.CensusTable.tile moveAndRange 10012 32 (by kernel_check_true)

private theorem tile7_1 : Holds moveAndRange 10044 10076 :=
  @SpaceCensus.CensusTable.tile moveAndRange 10044 32 (by kernel_check_true)

theorem movesRange7 : Holds moveAndRange 10012 10076 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

end Levine.RankThreeLowCharts.Chart5
