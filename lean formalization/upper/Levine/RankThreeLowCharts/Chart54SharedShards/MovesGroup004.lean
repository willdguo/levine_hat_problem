import Levine.RankThreeLowCharts.Chart54SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart54
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile16_0 : Holds moveAndRange 23832 23864 :=
  @SpaceCensus.CensusTable.tile moveAndRange 23832 32 (by kernel_check_true)

private theorem tile16_1 : Holds moveAndRange 23864 23896 :=
  @SpaceCensus.CensusTable.tile moveAndRange 23864 32 (by kernel_check_true)

theorem movesRange16 : Holds moveAndRange 23832 23896 :=
  (SpaceCensus.CensusTable.join tile16_0 tile16_1)

private theorem tile17_0 : Holds moveAndRange 23896 23928 :=
  @SpaceCensus.CensusTable.tile moveAndRange 23896 32 (by kernel_check_true)

private theorem tile17_1 : Holds moveAndRange 23928 23960 :=
  @SpaceCensus.CensusTable.tile moveAndRange 23928 32 (by kernel_check_true)

theorem movesRange17 : Holds moveAndRange 23896 23960 :=
  (SpaceCensus.CensusTable.join tile17_0 tile17_1)

private theorem tile18_0 : Holds moveAndRange 23960 23967 :=
  @SpaceCensus.CensusTable.tile moveAndRange 23960 7 (by kernel_check_true)

theorem movesRange18 : Holds moveAndRange 23960 23967 :=
  tile18_0

end Levine.RankThreeLowCharts.Chart54
