import Levine.RankThreeLowCharts.Chart197SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart197
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 44641 44673 :=
  @SpaceCensus.CensusTable.tile moveAndRange 44641 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 44673 44705 :=
  @SpaceCensus.CensusTable.tile moveAndRange 44673 32 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 44641 44705 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

private theorem tile5_0 : Holds moveAndRange 44705 44737 :=
  @SpaceCensus.CensusTable.tile moveAndRange 44705 32 (by kernel_check_true)

private theorem tile5_1 : Holds moveAndRange 44737 44769 :=
  @SpaceCensus.CensusTable.tile moveAndRange 44737 32 (by kernel_check_true)

theorem movesRange5 : Holds moveAndRange 44705 44769 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

private theorem tile6_0 : Holds moveAndRange 44769 44801 :=
  @SpaceCensus.CensusTable.tile moveAndRange 44769 32 (by kernel_check_true)

private theorem tile6_1 : Holds moveAndRange 44801 44833 :=
  @SpaceCensus.CensusTable.tile moveAndRange 44801 32 (by kernel_check_true)

theorem movesRange6 : Holds moveAndRange 44769 44833 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

private theorem tile7_0 : Holds moveAndRange 44833 44865 :=
  @SpaceCensus.CensusTable.tile moveAndRange 44833 32 (by kernel_check_true)

private theorem tile7_1 : Holds moveAndRange 44865 44897 :=
  @SpaceCensus.CensusTable.tile moveAndRange 44865 32 (by kernel_check_true)

theorem movesRange7 : Holds moveAndRange 44833 44897 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

end Levine.RankThreeLowCharts.Chart197
