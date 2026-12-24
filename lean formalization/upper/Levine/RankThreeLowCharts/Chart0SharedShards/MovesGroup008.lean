import Levine.RankThreeLowCharts.Chart0SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart0
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile32_0 : Holds moveAndRange 2048 2080 :=
  @SpaceCensus.CensusTable.tile moveAndRange 2048 32 (by kernel_check_true)

private theorem tile32_1 : Holds moveAndRange 2080 2112 :=
  @SpaceCensus.CensusTable.tile moveAndRange 2080 32 (by kernel_check_true)

theorem movesRange32 : Holds moveAndRange 2048 2112 :=
  (SpaceCensus.CensusTable.join tile32_0 tile32_1)

private theorem tile33_0 : Holds moveAndRange 2112 2144 :=
  @SpaceCensus.CensusTable.tile moveAndRange 2112 32 (by kernel_check_true)

private theorem tile33_1 : Holds moveAndRange 2144 2176 :=
  @SpaceCensus.CensusTable.tile moveAndRange 2144 32 (by kernel_check_true)

theorem movesRange33 : Holds moveAndRange 2112 2176 :=
  (SpaceCensus.CensusTable.join tile33_0 tile33_1)

private theorem tile34_0 : Holds moveAndRange 2176 2208 :=
  @SpaceCensus.CensusTable.tile moveAndRange 2176 32 (by kernel_check_true)

private theorem tile34_1 : Holds moveAndRange 2208 2240 :=
  @SpaceCensus.CensusTable.tile moveAndRange 2208 32 (by kernel_check_true)

theorem movesRange34 : Holds moveAndRange 2176 2240 :=
  (SpaceCensus.CensusTable.join tile34_0 tile34_1)

private theorem tile35_0 : Holds moveAndRange 2240 2272 :=
  @SpaceCensus.CensusTable.tile moveAndRange 2240 32 (by kernel_check_true)

private theorem tile35_1 : Holds moveAndRange 2272 2304 :=
  @SpaceCensus.CensusTable.tile moveAndRange 2272 32 (by kernel_check_true)

theorem movesRange35 : Holds moveAndRange 2240 2304 :=
  (SpaceCensus.CensusTable.join tile35_0 tile35_1)

end Levine.RankThreeLowCharts.Chart0
