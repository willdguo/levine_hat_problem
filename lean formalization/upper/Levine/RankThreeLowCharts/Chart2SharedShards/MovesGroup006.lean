import Levine.RankThreeLowCharts.Chart2SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart2
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile24_0 : Holds moveAndRange 8021 8053 :=
  @SpaceCensus.CensusTable.tile moveAndRange 8021 32 (by kernel_check_true)

private theorem tile24_1 : Holds moveAndRange 8053 8085 :=
  @SpaceCensus.CensusTable.tile moveAndRange 8053 32 (by kernel_check_true)

theorem movesRange24 : Holds moveAndRange 8021 8085 :=
  (SpaceCensus.CensusTable.join tile24_0 tile24_1)

private theorem tile25_0 : Holds moveAndRange 8085 8117 :=
  @SpaceCensus.CensusTable.tile moveAndRange 8085 32 (by kernel_check_true)

private theorem tile25_1 : Holds moveAndRange 8117 8149 :=
  @SpaceCensus.CensusTable.tile moveAndRange 8117 32 (by kernel_check_true)

theorem movesRange25 : Holds moveAndRange 8085 8149 :=
  (SpaceCensus.CensusTable.join tile25_0 tile25_1)

private theorem tile26_0 : Holds moveAndRange 8149 8181 :=
  @SpaceCensus.CensusTable.tile moveAndRange 8149 32 (by kernel_check_true)

private theorem tile26_1 : Holds moveAndRange 8181 8213 :=
  @SpaceCensus.CensusTable.tile moveAndRange 8181 32 (by kernel_check_true)

theorem movesRange26 : Holds moveAndRange 8149 8213 :=
  (SpaceCensus.CensusTable.join tile26_0 tile26_1)

private theorem tile27_0 : Holds moveAndRange 8213 8245 :=
  @SpaceCensus.CensusTable.tile moveAndRange 8213 32 (by kernel_check_true)

private theorem tile27_1 : Holds moveAndRange 8245 8277 :=
  @SpaceCensus.CensusTable.tile moveAndRange 8245 32 (by kernel_check_true)

theorem movesRange27 : Holds moveAndRange 8213 8277 :=
  (SpaceCensus.CensusTable.join tile27_0 tile27_1)

end Levine.RankThreeLowCharts.Chart2
