import Levine.RankThreeLowCharts.Chart0SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart0
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile72_0 : Holds moveAndRange 4608 4640 :=
  @SpaceCensus.CensusTable.tile moveAndRange 4608 32 (by kernel_check_true)

private theorem tile72_1 : Holds moveAndRange 4640 4672 :=
  @SpaceCensus.CensusTable.tile moveAndRange 4640 32 (by kernel_check_true)

theorem movesRange72 : Holds moveAndRange 4608 4672 :=
  (SpaceCensus.CensusTable.join tile72_0 tile72_1)

private theorem tile73_0 : Holds moveAndRange 4672 4704 :=
  @SpaceCensus.CensusTable.tile moveAndRange 4672 32 (by kernel_check_true)

private theorem tile73_1 : Holds moveAndRange 4704 4736 :=
  @SpaceCensus.CensusTable.tile moveAndRange 4704 32 (by kernel_check_true)

theorem movesRange73 : Holds moveAndRange 4672 4736 :=
  (SpaceCensus.CensusTable.join tile73_0 tile73_1)

private theorem tile74_0 : Holds moveAndRange 4736 4768 :=
  @SpaceCensus.CensusTable.tile moveAndRange 4736 32 (by kernel_check_true)

private theorem tile74_1 : Holds moveAndRange 4768 4800 :=
  @SpaceCensus.CensusTable.tile moveAndRange 4768 32 (by kernel_check_true)

theorem movesRange74 : Holds moveAndRange 4736 4800 :=
  (SpaceCensus.CensusTable.join tile74_0 tile74_1)

private theorem tile75_0 : Holds moveAndRange 4800 4832 :=
  @SpaceCensus.CensusTable.tile moveAndRange 4800 32 (by kernel_check_true)

private theorem tile75_1 : Holds moveAndRange 4832 4864 :=
  @SpaceCensus.CensusTable.tile moveAndRange 4832 32 (by kernel_check_true)

theorem movesRange75 : Holds moveAndRange 4800 4864 :=
  (SpaceCensus.CensusTable.join tile75_0 tile75_1)

end Levine.RankThreeLowCharts.Chart0
