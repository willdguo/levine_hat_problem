import Levine.RankThreeLowCharts.Chart0SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart0
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile8_0 : Holds moveAndRange 512 544 :=
  @SpaceCensus.CensusTable.tile moveAndRange 512 32 (by kernel_check_true)

private theorem tile8_1 : Holds moveAndRange 544 576 :=
  @SpaceCensus.CensusTable.tile moveAndRange 544 32 (by kernel_check_true)

theorem movesRange8 : Holds moveAndRange 512 576 :=
  (SpaceCensus.CensusTable.join tile8_0 tile8_1)

private theorem tile9_0 : Holds moveAndRange 576 608 :=
  @SpaceCensus.CensusTable.tile moveAndRange 576 32 (by kernel_check_true)

private theorem tile9_1 : Holds moveAndRange 608 640 :=
  @SpaceCensus.CensusTable.tile moveAndRange 608 32 (by kernel_check_true)

theorem movesRange9 : Holds moveAndRange 576 640 :=
  (SpaceCensus.CensusTable.join tile9_0 tile9_1)

private theorem tile10_0 : Holds moveAndRange 640 672 :=
  @SpaceCensus.CensusTable.tile moveAndRange 640 32 (by kernel_check_true)

private theorem tile10_1 : Holds moveAndRange 672 704 :=
  @SpaceCensus.CensusTable.tile moveAndRange 672 32 (by kernel_check_true)

theorem movesRange10 : Holds moveAndRange 640 704 :=
  (SpaceCensus.CensusTable.join tile10_0 tile10_1)

private theorem tile11_0 : Holds moveAndRange 704 736 :=
  @SpaceCensus.CensusTable.tile moveAndRange 704 32 (by kernel_check_true)

private theorem tile11_1 : Holds moveAndRange 736 768 :=
  @SpaceCensus.CensusTable.tile moveAndRange 736 32 (by kernel_check_true)

theorem movesRange11 : Holds moveAndRange 704 768 :=
  (SpaceCensus.CensusTable.join tile11_0 tile11_1)

end Levine.RankThreeLowCharts.Chart0
