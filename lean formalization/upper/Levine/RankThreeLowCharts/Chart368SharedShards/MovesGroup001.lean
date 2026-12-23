import Levine.RankThreeLowCharts.Chart368SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart368
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 63037 63069 :=
  @SpaceCensus.CensusTable.tile moveAndRange 63037 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 63069 63101 :=
  @SpaceCensus.CensusTable.tile moveAndRange 63069 32 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 63037 63101 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

private theorem tile5_0 : Holds moveAndRange 63101 63133 :=
  @SpaceCensus.CensusTable.tile moveAndRange 63101 32 (by kernel_check_true)

private theorem tile5_1 : Holds moveAndRange 63133 63165 :=
  @SpaceCensus.CensusTable.tile moveAndRange 63133 32 (by kernel_check_true)

theorem movesRange5 : Holds moveAndRange 63101 63165 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

private theorem tile6_0 : Holds moveAndRange 63165 63197 :=
  @SpaceCensus.CensusTable.tile moveAndRange 63165 32 (by kernel_check_true)

private theorem tile6_1 : Holds moveAndRange 63197 63229 :=
  @SpaceCensus.CensusTable.tile moveAndRange 63197 32 (by kernel_check_true)

theorem movesRange6 : Holds moveAndRange 63165 63229 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

private theorem tile7_0 : Holds moveAndRange 63229 63261 :=
  @SpaceCensus.CensusTable.tile moveAndRange 63229 32 (by kernel_check_true)

private theorem tile7_1 : Holds moveAndRange 63261 63293 :=
  @SpaceCensus.CensusTable.tile moveAndRange 63261 32 (by kernel_check_true)

theorem movesRange7 : Holds moveAndRange 63229 63293 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

end Levine.RankThreeLowCharts.Chart368
