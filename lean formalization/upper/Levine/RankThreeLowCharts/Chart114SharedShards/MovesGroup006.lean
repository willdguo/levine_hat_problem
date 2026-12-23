import Levine.RankThreeLowCharts.Chart114SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart114
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile24_0 : Holds moveAndRange 35885 35917 :=
  @SpaceCensus.CensusTable.tile moveAndRange 35885 32 (by kernel_check_true)

private theorem tile24_1 : Holds moveAndRange 35917 35949 :=
  @SpaceCensus.CensusTable.tile moveAndRange 35917 32 (by kernel_check_true)

theorem movesRange24 : Holds moveAndRange 35885 35949 :=
  (SpaceCensus.CensusTable.join tile24_0 tile24_1)

private theorem tile25_0 : Holds moveAndRange 35949 35981 :=
  @SpaceCensus.CensusTable.tile moveAndRange 35949 32 (by kernel_check_true)

private theorem tile25_1 : Holds moveAndRange 35981 36013 :=
  @SpaceCensus.CensusTable.tile moveAndRange 35981 32 (by kernel_check_true)

theorem movesRange25 : Holds moveAndRange 35949 36013 :=
  (SpaceCensus.CensusTable.join tile25_0 tile25_1)

private theorem tile26_0 : Holds moveAndRange 36013 36045 :=
  @SpaceCensus.CensusTable.tile moveAndRange 36013 32 (by kernel_check_true)

private theorem tile26_1 : Holds moveAndRange 36045 36077 :=
  @SpaceCensus.CensusTable.tile moveAndRange 36045 32 (by kernel_check_true)

theorem movesRange26 : Holds moveAndRange 36013 36077 :=
  (SpaceCensus.CensusTable.join tile26_0 tile26_1)

private theorem tile27_0 : Holds moveAndRange 36077 36109 :=
  @SpaceCensus.CensusTable.tile moveAndRange 36077 32 (by kernel_check_true)

private theorem tile27_1 : Holds moveAndRange 36109 36141 :=
  @SpaceCensus.CensusTable.tile moveAndRange 36109 32 (by kernel_check_true)

theorem movesRange27 : Holds moveAndRange 36077 36141 :=
  (SpaceCensus.CensusTable.join tile27_0 tile27_1)

end Levine.RankThreeLowCharts.Chart114
