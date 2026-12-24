import Levine.RankThreeLowCharts.Chart55SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart55
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile8_0 : Holds moveAndRange 24479 24511 :=
  @SpaceCensus.CensusTable.tile moveAndRange 24479 32 (by kernel_check_true)

private theorem tile8_1 : Holds moveAndRange 24511 24543 :=
  @SpaceCensus.CensusTable.tile moveAndRange 24511 32 (by kernel_check_true)

theorem movesRange8 : Holds moveAndRange 24479 24543 :=
  (SpaceCensus.CensusTable.join tile8_0 tile8_1)

private theorem tile9_0 : Holds moveAndRange 24543 24575 :=
  @SpaceCensus.CensusTable.tile moveAndRange 24543 32 (by kernel_check_true)

private theorem tile9_1 : Holds moveAndRange 24575 24607 :=
  @SpaceCensus.CensusTable.tile moveAndRange 24575 32 (by kernel_check_true)

theorem movesRange9 : Holds moveAndRange 24543 24607 :=
  (SpaceCensus.CensusTable.join tile9_0 tile9_1)

private theorem tile10_0 : Holds moveAndRange 24607 24639 :=
  @SpaceCensus.CensusTable.tile moveAndRange 24607 32 (by kernel_check_true)

private theorem tile10_1 : Holds moveAndRange 24639 24671 :=
  @SpaceCensus.CensusTable.tile moveAndRange 24639 32 (by kernel_check_true)

theorem movesRange10 : Holds moveAndRange 24607 24671 :=
  (SpaceCensus.CensusTable.join tile10_0 tile10_1)

private theorem tile11_0 : Holds moveAndRange 24671 24703 :=
  @SpaceCensus.CensusTable.tile moveAndRange 24671 32 (by kernel_check_true)

private theorem tile11_1 : Holds moveAndRange 24703 24735 :=
  @SpaceCensus.CensusTable.tile moveAndRange 24703 32 (by kernel_check_true)

theorem movesRange11 : Holds moveAndRange 24671 24735 :=
  (SpaceCensus.CensusTable.join tile11_0 tile11_1)

end Levine.RankThreeLowCharts.Chart55
