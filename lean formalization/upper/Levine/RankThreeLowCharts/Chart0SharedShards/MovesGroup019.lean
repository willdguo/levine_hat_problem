import Levine.RankThreeLowCharts.Chart0SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart0
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile76_0 : Holds moveAndRange 4864 4896 :=
  @SpaceCensus.CensusTable.tile moveAndRange 4864 32 (by kernel_check_true)

private theorem tile76_1 : Holds moveAndRange 4896 4928 :=
  @SpaceCensus.CensusTable.tile moveAndRange 4896 32 (by kernel_check_true)

theorem movesRange76 : Holds moveAndRange 4864 4928 :=
  (SpaceCensus.CensusTable.join tile76_0 tile76_1)

private theorem tile77_0 : Holds moveAndRange 4928 4960 :=
  @SpaceCensus.CensusTable.tile moveAndRange 4928 32 (by kernel_check_true)

private theorem tile77_1 : Holds moveAndRange 4960 4992 :=
  @SpaceCensus.CensusTable.tile moveAndRange 4960 32 (by kernel_check_true)

theorem movesRange77 : Holds moveAndRange 4928 4992 :=
  (SpaceCensus.CensusTable.join tile77_0 tile77_1)

private theorem tile78_0 : Holds moveAndRange 4992 5024 :=
  @SpaceCensus.CensusTable.tile moveAndRange 4992 32 (by kernel_check_true)

private theorem tile78_1 : Holds moveAndRange 5024 5056 :=
  @SpaceCensus.CensusTable.tile moveAndRange 5024 32 (by kernel_check_true)

theorem movesRange78 : Holds moveAndRange 4992 5056 :=
  (SpaceCensus.CensusTable.join tile78_0 tile78_1)

private theorem tile79_0 : Holds moveAndRange 5056 5088 :=
  @SpaceCensus.CensusTable.tile moveAndRange 5056 32 (by kernel_check_true)

private theorem tile79_1 : Holds moveAndRange 5088 5120 :=
  @SpaceCensus.CensusTable.tile moveAndRange 5088 32 (by kernel_check_true)

theorem movesRange79 : Holds moveAndRange 5056 5120 :=
  (SpaceCensus.CensusTable.join tile79_0 tile79_1)

end Levine.RankThreeLowCharts.Chart0
