import Levine.RankThreeLowCharts.Chart376SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart376
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 65737 65769 :=
  @SpaceCensus.CensusTable.tile moveAndRange 65737 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 65769 65801 :=
  @SpaceCensus.CensusTable.tile moveAndRange 65769 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 65737 65801 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

private theorem tile1_0 : Holds moveAndRange 65801 65833 :=
  @SpaceCensus.CensusTable.tile moveAndRange 65801 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 65833 65865 :=
  @SpaceCensus.CensusTable.tile moveAndRange 65833 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 65801 65865 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

private theorem tile2_0 : Holds moveAndRange 65865 65897 :=
  @SpaceCensus.CensusTable.tile moveAndRange 65865 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 65897 65929 :=
  @SpaceCensus.CensusTable.tile moveAndRange 65897 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 65865 65929 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

private theorem tile3_0 : Holds moveAndRange 65929 65961 :=
  @SpaceCensus.CensusTable.tile moveAndRange 65929 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 65961 65993 :=
  @SpaceCensus.CensusTable.tile moveAndRange 65961 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 65929 65993 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart376
