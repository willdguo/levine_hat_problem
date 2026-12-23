import Levine.RankThreeLowCharts.Chart524SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart524
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 82978 83010 :=
  @SpaceCensus.CensusTable.tile moveAndRange 82978 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 83010 83042 :=
  @SpaceCensus.CensusTable.tile moveAndRange 83010 32 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 82978 83042 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

private theorem tile5_0 : Holds moveAndRange 83042 83059 :=
  @SpaceCensus.CensusTable.tile moveAndRange 83042 17 (by kernel_check_true)

theorem movesRange5 : Holds moveAndRange 83042 83059 :=
  tile5_0

end Levine.RankThreeLowCharts.Chart524
