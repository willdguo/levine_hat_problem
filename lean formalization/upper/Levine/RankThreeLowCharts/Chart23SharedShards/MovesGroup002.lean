import Levine.RankThreeLowCharts.Chart23SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart23
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile8_0 : Holds moveAndRange 15304 15336 :=
  @SpaceCensus.CensusTable.tile moveAndRange 15304 32 (by kernel_check_true)

private theorem tile8_1 : Holds moveAndRange 15336 15368 :=
  @SpaceCensus.CensusTable.tile moveAndRange 15336 32 (by kernel_check_true)

theorem movesRange8 : Holds moveAndRange 15304 15368 :=
  (SpaceCensus.CensusTable.join tile8_0 tile8_1)

private theorem tile9_0 : Holds moveAndRange 15368 15400 :=
  @SpaceCensus.CensusTable.tile moveAndRange 15368 32 (by kernel_check_true)

private theorem tile9_1 : Holds moveAndRange 15400 15432 :=
  @SpaceCensus.CensusTable.tile moveAndRange 15400 32 (by kernel_check_true)

theorem movesRange9 : Holds moveAndRange 15368 15432 :=
  (SpaceCensus.CensusTable.join tile9_0 tile9_1)

private theorem tile10_0 : Holds moveAndRange 15432 15464 :=
  @SpaceCensus.CensusTable.tile moveAndRange 15432 32 (by kernel_check_true)

private theorem tile10_1 : Holds moveAndRange 15464 15496 :=
  @SpaceCensus.CensusTable.tile moveAndRange 15464 32 (by kernel_check_true)

theorem movesRange10 : Holds moveAndRange 15432 15496 :=
  (SpaceCensus.CensusTable.join tile10_0 tile10_1)

private theorem tile11_0 : Holds moveAndRange 15496 15528 :=
  @SpaceCensus.CensusTable.tile moveAndRange 15496 32 (by kernel_check_true)

private theorem tile11_1 : Holds moveAndRange 15528 15560 :=
  @SpaceCensus.CensusTable.tile moveAndRange 15528 32 (by kernel_check_true)

theorem movesRange11 : Holds moveAndRange 15496 15560 :=
  (SpaceCensus.CensusTable.join tile11_0 tile11_1)

end Levine.RankThreeLowCharts.Chart23
