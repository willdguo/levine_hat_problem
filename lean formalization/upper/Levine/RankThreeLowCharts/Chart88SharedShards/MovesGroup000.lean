import Levine.RankThreeLowCharts.Chart88SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart88
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 30923 30955 :=
  @SpaceCensus.CensusTable.tile moveAndRange 30923 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 30955 30987 :=
  @SpaceCensus.CensusTable.tile moveAndRange 30955 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 30923 30987 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

private theorem tile1_0 : Holds moveAndRange 30987 31019 :=
  @SpaceCensus.CensusTable.tile moveAndRange 30987 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 31019 31051 :=
  @SpaceCensus.CensusTable.tile moveAndRange 31019 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 30987 31051 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

private theorem tile2_0 : Holds moveAndRange 31051 31083 :=
  @SpaceCensus.CensusTable.tile moveAndRange 31051 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 31083 31115 :=
  @SpaceCensus.CensusTable.tile moveAndRange 31083 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 31051 31115 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

private theorem tile3_0 : Holds moveAndRange 31115 31147 :=
  @SpaceCensus.CensusTable.tile moveAndRange 31115 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 31147 31179 :=
  @SpaceCensus.CensusTable.tile moveAndRange 31147 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 31115 31179 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart88
