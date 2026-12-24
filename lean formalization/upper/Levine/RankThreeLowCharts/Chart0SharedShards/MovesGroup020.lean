import Levine.RankThreeLowCharts.Chart0SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart0
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile80_0 : Holds moveAndRange 5120 5152 :=
  @SpaceCensus.CensusTable.tile moveAndRange 5120 32 (by kernel_check_true)

private theorem tile80_1 : Holds moveAndRange 5152 5184 :=
  @SpaceCensus.CensusTable.tile moveAndRange 5152 32 (by kernel_check_true)

theorem movesRange80 : Holds moveAndRange 5120 5184 :=
  (SpaceCensus.CensusTable.join tile80_0 tile80_1)

private theorem tile81_0 : Holds moveAndRange 5184 5216 :=
  @SpaceCensus.CensusTable.tile moveAndRange 5184 32 (by kernel_check_true)

private theorem tile81_1 : Holds moveAndRange 5216 5248 :=
  @SpaceCensus.CensusTable.tile moveAndRange 5216 32 (by kernel_check_true)

theorem movesRange81 : Holds moveAndRange 5184 5248 :=
  (SpaceCensus.CensusTable.join tile81_0 tile81_1)

private theorem tile82_0 : Holds moveAndRange 5248 5280 :=
  @SpaceCensus.CensusTable.tile moveAndRange 5248 32 (by kernel_check_true)

private theorem tile82_1 : Holds moveAndRange 5280 5312 :=
  @SpaceCensus.CensusTable.tile moveAndRange 5280 32 (by kernel_check_true)

theorem movesRange82 : Holds moveAndRange 5248 5312 :=
  (SpaceCensus.CensusTable.join tile82_0 tile82_1)

private theorem tile83_0 : Holds moveAndRange 5312 5344 :=
  @SpaceCensus.CensusTable.tile moveAndRange 5312 32 (by kernel_check_true)

private theorem tile83_1 : Holds moveAndRange 5344 5376 :=
  @SpaceCensus.CensusTable.tile moveAndRange 5344 32 (by kernel_check_true)

theorem movesRange83 : Holds moveAndRange 5312 5376 :=
  (SpaceCensus.CensusTable.join tile83_0 tile83_1)

end Levine.RankThreeLowCharts.Chart0
