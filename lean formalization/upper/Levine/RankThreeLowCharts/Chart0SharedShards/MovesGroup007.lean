import Levine.RankThreeLowCharts.Chart0SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart0
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile28_0 : Holds moveAndRange 1792 1824 :=
  @SpaceCensus.CensusTable.tile moveAndRange 1792 32 (by kernel_check_true)

private theorem tile28_1 : Holds moveAndRange 1824 1856 :=
  @SpaceCensus.CensusTable.tile moveAndRange 1824 32 (by kernel_check_true)

theorem movesRange28 : Holds moveAndRange 1792 1856 :=
  (SpaceCensus.CensusTable.join tile28_0 tile28_1)

private theorem tile29_0 : Holds moveAndRange 1856 1888 :=
  @SpaceCensus.CensusTable.tile moveAndRange 1856 32 (by kernel_check_true)

private theorem tile29_1 : Holds moveAndRange 1888 1920 :=
  @SpaceCensus.CensusTable.tile moveAndRange 1888 32 (by kernel_check_true)

theorem movesRange29 : Holds moveAndRange 1856 1920 :=
  (SpaceCensus.CensusTable.join tile29_0 tile29_1)

private theorem tile30_0 : Holds moveAndRange 1920 1952 :=
  @SpaceCensus.CensusTable.tile moveAndRange 1920 32 (by kernel_check_true)

private theorem tile30_1 : Holds moveAndRange 1952 1984 :=
  @SpaceCensus.CensusTable.tile moveAndRange 1952 32 (by kernel_check_true)

theorem movesRange30 : Holds moveAndRange 1920 1984 :=
  (SpaceCensus.CensusTable.join tile30_0 tile30_1)

private theorem tile31_0 : Holds moveAndRange 1984 2016 :=
  @SpaceCensus.CensusTable.tile moveAndRange 1984 32 (by kernel_check_true)

private theorem tile31_1 : Holds moveAndRange 2016 2048 :=
  @SpaceCensus.CensusTable.tile moveAndRange 2016 32 (by kernel_check_true)

theorem movesRange31 : Holds moveAndRange 1984 2048 :=
  (SpaceCensus.CensusTable.join tile31_0 tile31_1)

end Levine.RankThreeLowCharts.Chart0
