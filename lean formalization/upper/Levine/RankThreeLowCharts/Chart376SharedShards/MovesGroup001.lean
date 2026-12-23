import Levine.RankThreeLowCharts.Chart376SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart376
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 65993 66025 :=
  @SpaceCensus.CensusTable.tile moveAndRange 65993 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 66025 66057 :=
  @SpaceCensus.CensusTable.tile moveAndRange 66025 32 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 65993 66057 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

private theorem tile5_0 : Holds moveAndRange 66057 66089 :=
  @SpaceCensus.CensusTable.tile moveAndRange 66057 32 (by kernel_check_true)

private theorem tile5_1 : Holds moveAndRange 66089 66121 :=
  @SpaceCensus.CensusTable.tile moveAndRange 66089 32 (by kernel_check_true)

theorem movesRange5 : Holds moveAndRange 66057 66121 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

private theorem tile6_0 : Holds moveAndRange 66121 66153 :=
  @SpaceCensus.CensusTable.tile moveAndRange 66121 32 (by kernel_check_true)

private theorem tile6_1 : Holds moveAndRange 66153 66174 :=
  @SpaceCensus.CensusTable.tile moveAndRange 66153 21 (by kernel_check_true)

theorem movesRange6 : Holds moveAndRange 66121 66174 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

end Levine.RankThreeLowCharts.Chart376
