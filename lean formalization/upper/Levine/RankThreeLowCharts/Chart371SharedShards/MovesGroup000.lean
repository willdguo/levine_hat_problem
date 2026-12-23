import Levine.RankThreeLowCharts.Chart371SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart371
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 63821 63853 :=
  @SpaceCensus.CensusTable.tile moveAndRange 63821 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 63853 63885 :=
  @SpaceCensus.CensusTable.tile moveAndRange 63853 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 63821 63885 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

private theorem tile1_0 : Holds moveAndRange 63885 63917 :=
  @SpaceCensus.CensusTable.tile moveAndRange 63885 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 63917 63949 :=
  @SpaceCensus.CensusTable.tile moveAndRange 63917 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 63885 63949 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

private theorem tile2_0 : Holds moveAndRange 63949 63981 :=
  @SpaceCensus.CensusTable.tile moveAndRange 63949 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 63981 64013 :=
  @SpaceCensus.CensusTable.tile moveAndRange 63981 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 63949 64013 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

private theorem tile3_0 : Holds moveAndRange 64013 64045 :=
  @SpaceCensus.CensusTable.tile moveAndRange 64013 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 64045 64077 :=
  @SpaceCensus.CensusTable.tile moveAndRange 64045 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 64013 64077 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart371
