import Levine.RankThreeLowCharts.Chart631SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart631
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 88021 88053 :=
  @SpaceCensus.CensusTable.tile moveAndRange 88021 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 88053 88085 :=
  @SpaceCensus.CensusTable.tile moveAndRange 88053 32 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 88021 88085 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

private theorem tile5_0 : Holds moveAndRange 88085 88117 :=
  @SpaceCensus.CensusTable.tile moveAndRange 88085 32 (by kernel_check_true)

private theorem tile5_1 : Holds moveAndRange 88117 88149 :=
  @SpaceCensus.CensusTable.tile moveAndRange 88117 32 (by kernel_check_true)

theorem movesRange5 : Holds moveAndRange 88085 88149 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

private theorem tile6_0 : Holds moveAndRange 88149 88181 :=
  @SpaceCensus.CensusTable.tile moveAndRange 88149 32 (by kernel_check_true)

private theorem tile6_1 : Holds moveAndRange 88181 88213 :=
  @SpaceCensus.CensusTable.tile moveAndRange 88181 32 (by kernel_check_true)

theorem movesRange6 : Holds moveAndRange 88149 88213 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

private theorem tile7_0 : Holds moveAndRange 88213 88245 :=
  @SpaceCensus.CensusTable.tile moveAndRange 88213 32 (by kernel_check_true)

private theorem tile7_1 : Holds moveAndRange 88245 88277 :=
  @SpaceCensus.CensusTable.tile moveAndRange 88245 32 (by kernel_check_true)

theorem movesRange7 : Holds moveAndRange 88213 88277 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

end Levine.RankThreeLowCharts.Chart631
