import Levine.RankThreeLowCharts.Chart436SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart436
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile8_0 : Holds moveAndRange 70898 70930 :=
  @SpaceCensus.CensusTable.tile moveAndRange 70898 32 (by kernel_check_true)

private theorem tile8_1 : Holds moveAndRange 70930 70962 :=
  @SpaceCensus.CensusTable.tile moveAndRange 70930 32 (by kernel_check_true)

theorem movesRange8 : Holds moveAndRange 70898 70962 :=
  (SpaceCensus.CensusTable.join tile8_0 tile8_1)

private theorem tile9_0 : Holds moveAndRange 70962 70994 :=
  @SpaceCensus.CensusTable.tile moveAndRange 70962 32 (by kernel_check_true)

private theorem tile9_1 : Holds moveAndRange 70994 71026 :=
  @SpaceCensus.CensusTable.tile moveAndRange 70994 32 (by kernel_check_true)

theorem movesRange9 : Holds moveAndRange 70962 71026 :=
  (SpaceCensus.CensusTable.join tile9_0 tile9_1)

private theorem tile10_0 : Holds moveAndRange 71026 71053 :=
  @SpaceCensus.CensusTable.tile moveAndRange 71026 27 (by kernel_check_true)

theorem movesRange10 : Holds moveAndRange 71026 71053 :=
  tile10_0

end Levine.RankThreeLowCharts.Chart436
