import Levine.RankThreeLowCharts.Chart56SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart56
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile12_0 : Holds moveAndRange 25901 25933 :=
  @SpaceCensus.CensusTable.tile moveAndRange 25901 32 (by kernel_check_true)

private theorem tile12_1 : Holds moveAndRange 25933 25965 :=
  @SpaceCensus.CensusTable.tile moveAndRange 25933 32 (by kernel_check_true)

theorem movesRange12 : Holds moveAndRange 25901 25965 :=
  (SpaceCensus.CensusTable.join tile12_0 tile12_1)

private theorem tile13_0 : Holds moveAndRange 25965 25991 :=
  @SpaceCensus.CensusTable.tile moveAndRange 25965 26 (by kernel_check_true)

theorem movesRange13 : Holds moveAndRange 25965 25991 :=
  tile13_0

end Levine.RankThreeLowCharts.Chart56
