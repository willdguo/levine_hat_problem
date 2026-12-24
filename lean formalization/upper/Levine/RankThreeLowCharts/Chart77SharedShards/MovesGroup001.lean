import Levine.RankThreeLowCharts.Chart77SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart77
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 28361 28393 :=
  @SpaceCensus.CensusTable.tile moveAndRange 28361 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 28393 28425 :=
  @SpaceCensus.CensusTable.tile moveAndRange 28393 32 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 28361 28425 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

private theorem tile5_0 : Holds moveAndRange 28425 28457 :=
  @SpaceCensus.CensusTable.tile moveAndRange 28425 32 (by kernel_check_true)

private theorem tile5_1 : Holds moveAndRange 28457 28489 :=
  @SpaceCensus.CensusTable.tile moveAndRange 28457 32 (by kernel_check_true)

theorem movesRange5 : Holds moveAndRange 28425 28489 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

private theorem tile6_0 : Holds moveAndRange 28489 28521 :=
  @SpaceCensus.CensusTable.tile moveAndRange 28489 32 (by kernel_check_true)

private theorem tile6_1 : Holds moveAndRange 28521 28553 :=
  @SpaceCensus.CensusTable.tile moveAndRange 28521 32 (by kernel_check_true)

theorem movesRange6 : Holds moveAndRange 28489 28553 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

private theorem tile7_0 : Holds moveAndRange 28553 28585 :=
  @SpaceCensus.CensusTable.tile moveAndRange 28553 32 (by kernel_check_true)

private theorem tile7_1 : Holds moveAndRange 28585 28617 :=
  @SpaceCensus.CensusTable.tile moveAndRange 28585 32 (by kernel_check_true)

theorem movesRange7 : Holds moveAndRange 28553 28617 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

end Levine.RankThreeLowCharts.Chart77
