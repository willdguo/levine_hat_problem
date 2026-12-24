import Levine.RankThreeLowCharts.Chart0SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart0
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile24_0 : Holds moveAndRange 1536 1568 :=
  @SpaceCensus.CensusTable.tile moveAndRange 1536 32 (by kernel_check_true)

private theorem tile24_1 : Holds moveAndRange 1568 1600 :=
  @SpaceCensus.CensusTable.tile moveAndRange 1568 32 (by kernel_check_true)

theorem movesRange24 : Holds moveAndRange 1536 1600 :=
  (SpaceCensus.CensusTable.join tile24_0 tile24_1)

private theorem tile25_0 : Holds moveAndRange 1600 1632 :=
  @SpaceCensus.CensusTable.tile moveAndRange 1600 32 (by kernel_check_true)

private theorem tile25_1 : Holds moveAndRange 1632 1664 :=
  @SpaceCensus.CensusTable.tile moveAndRange 1632 32 (by kernel_check_true)

theorem movesRange25 : Holds moveAndRange 1600 1664 :=
  (SpaceCensus.CensusTable.join tile25_0 tile25_1)

private theorem tile26_0 : Holds moveAndRange 1664 1696 :=
  @SpaceCensus.CensusTable.tile moveAndRange 1664 32 (by kernel_check_true)

private theorem tile26_1 : Holds moveAndRange 1696 1728 :=
  @SpaceCensus.CensusTable.tile moveAndRange 1696 32 (by kernel_check_true)

theorem movesRange26 : Holds moveAndRange 1664 1728 :=
  (SpaceCensus.CensusTable.join tile26_0 tile26_1)

private theorem tile27_0 : Holds moveAndRange 1728 1760 :=
  @SpaceCensus.CensusTable.tile moveAndRange 1728 32 (by kernel_check_true)

private theorem tile27_1 : Holds moveAndRange 1760 1792 :=
  @SpaceCensus.CensusTable.tile moveAndRange 1760 32 (by kernel_check_true)

theorem movesRange27 : Holds moveAndRange 1728 1792 :=
  (SpaceCensus.CensusTable.join tile27_0 tile27_1)

end Levine.RankThreeLowCharts.Chart0
