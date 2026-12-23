import Levine.RankThreeLowCharts.Chart51SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart51
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile16_0 : Holds moveAndRange 21328 21360 :=
  @SpaceCensus.CensusTable.tile moveAndRange 21328 32 (by kernel_check_true)

private theorem tile16_1 : Holds moveAndRange 21360 21392 :=
  @SpaceCensus.CensusTable.tile moveAndRange 21360 32 (by kernel_check_true)

theorem movesRange16 : Holds moveAndRange 21328 21392 :=
  (SpaceCensus.CensusTable.join tile16_0 tile16_1)

private theorem tile17_0 : Holds moveAndRange 21392 21424 :=
  @SpaceCensus.CensusTable.tile moveAndRange 21392 32 (by kernel_check_true)

private theorem tile17_1 : Holds moveAndRange 21424 21456 :=
  @SpaceCensus.CensusTable.tile moveAndRange 21424 32 (by kernel_check_true)

theorem movesRange17 : Holds moveAndRange 21392 21456 :=
  (SpaceCensus.CensusTable.join tile17_0 tile17_1)

private theorem tile18_0 : Holds moveAndRange 21456 21470 :=
  @SpaceCensus.CensusTable.tile moveAndRange 21456 14 (by kernel_check_true)

theorem movesRange18 : Holds moveAndRange 21456 21470 :=
  tile18_0

end Levine.RankThreeLowCharts.Chart51
