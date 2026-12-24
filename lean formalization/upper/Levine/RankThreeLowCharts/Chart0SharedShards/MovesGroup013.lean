import Levine.RankThreeLowCharts.Chart0SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart0
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile52_0 : Holds moveAndRange 3328 3360 :=
  @SpaceCensus.CensusTable.tile moveAndRange 3328 32 (by kernel_check_true)

private theorem tile52_1 : Holds moveAndRange 3360 3392 :=
  @SpaceCensus.CensusTable.tile moveAndRange 3360 32 (by kernel_check_true)

theorem movesRange52 : Holds moveAndRange 3328 3392 :=
  (SpaceCensus.CensusTable.join tile52_0 tile52_1)

private theorem tile53_0 : Holds moveAndRange 3392 3424 :=
  @SpaceCensus.CensusTable.tile moveAndRange 3392 32 (by kernel_check_true)

private theorem tile53_1 : Holds moveAndRange 3424 3456 :=
  @SpaceCensus.CensusTable.tile moveAndRange 3424 32 (by kernel_check_true)

theorem movesRange53 : Holds moveAndRange 3392 3456 :=
  (SpaceCensus.CensusTable.join tile53_0 tile53_1)

private theorem tile54_0 : Holds moveAndRange 3456 3488 :=
  @SpaceCensus.CensusTable.tile moveAndRange 3456 32 (by kernel_check_true)

private theorem tile54_1 : Holds moveAndRange 3488 3520 :=
  @SpaceCensus.CensusTable.tile moveAndRange 3488 32 (by kernel_check_true)

theorem movesRange54 : Holds moveAndRange 3456 3520 :=
  (SpaceCensus.CensusTable.join tile54_0 tile54_1)

private theorem tile55_0 : Holds moveAndRange 3520 3552 :=
  @SpaceCensus.CensusTable.tile moveAndRange 3520 32 (by kernel_check_true)

private theorem tile55_1 : Holds moveAndRange 3552 3584 :=
  @SpaceCensus.CensusTable.tile moveAndRange 3552 32 (by kernel_check_true)

theorem movesRange55 : Holds moveAndRange 3520 3584 :=
  (SpaceCensus.CensusTable.join tile55_0 tile55_1)

end Levine.RankThreeLowCharts.Chart0
