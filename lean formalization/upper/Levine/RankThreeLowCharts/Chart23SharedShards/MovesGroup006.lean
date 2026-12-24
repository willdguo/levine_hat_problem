import Levine.RankThreeLowCharts.Chart23SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart23
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile24_0 : Holds moveAndRange 16328 16360 :=
  @SpaceCensus.CensusTable.tile moveAndRange 16328 32 (by kernel_check_true)

private theorem tile24_1 : Holds moveAndRange 16360 16392 :=
  @SpaceCensus.CensusTable.tile moveAndRange 16360 32 (by kernel_check_true)

theorem movesRange24 : Holds moveAndRange 16328 16392 :=
  (SpaceCensus.CensusTable.join tile24_0 tile24_1)

private theorem tile25_0 : Holds moveAndRange 16392 16424 :=
  @SpaceCensus.CensusTable.tile moveAndRange 16392 32 (by kernel_check_true)

private theorem tile25_1 : Holds moveAndRange 16424 16456 :=
  @SpaceCensus.CensusTable.tile moveAndRange 16424 32 (by kernel_check_true)

theorem movesRange25 : Holds moveAndRange 16392 16456 :=
  (SpaceCensus.CensusTable.join tile25_0 tile25_1)

private theorem tile26_0 : Holds moveAndRange 16456 16474 :=
  @SpaceCensus.CensusTable.tile moveAndRange 16456 18 (by kernel_check_true)

theorem movesRange26 : Holds moveAndRange 16456 16474 :=
  tile26_0

end Levine.RankThreeLowCharts.Chart23
