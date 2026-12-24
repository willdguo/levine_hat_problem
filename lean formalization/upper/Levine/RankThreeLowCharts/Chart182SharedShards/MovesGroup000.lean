import Levine.RankThreeLowCharts.Chart182SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart182
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 41761 41793 :=
  @SpaceCensus.CensusTable.tile moveAndRange 41761 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 41793 41825 :=
  @SpaceCensus.CensusTable.tile moveAndRange 41793 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 41761 41825 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

private theorem tile1_0 : Holds moveAndRange 41825 41857 :=
  @SpaceCensus.CensusTable.tile moveAndRange 41825 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 41857 41889 :=
  @SpaceCensus.CensusTable.tile moveAndRange 41857 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 41825 41889 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

private theorem tile2_0 : Holds moveAndRange 41889 41921 :=
  @SpaceCensus.CensusTable.tile moveAndRange 41889 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 41921 41953 :=
  @SpaceCensus.CensusTable.tile moveAndRange 41921 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 41889 41953 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

private theorem tile3_0 : Holds moveAndRange 41953 41985 :=
  @SpaceCensus.CensusTable.tile moveAndRange 41953 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 41985 42017 :=
  @SpaceCensus.CensusTable.tile moveAndRange 41985 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 41953 42017 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart182
