import Levine.RankThreeLowCharts.Chart0SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart0
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile60_0 : Holds moveAndRange 3840 3872 :=
  @SpaceCensus.CensusTable.tile moveAndRange 3840 32 (by kernel_check_true)

private theorem tile60_1 : Holds moveAndRange 3872 3904 :=
  @SpaceCensus.CensusTable.tile moveAndRange 3872 32 (by kernel_check_true)

theorem movesRange60 : Holds moveAndRange 3840 3904 :=
  (SpaceCensus.CensusTable.join tile60_0 tile60_1)

private theorem tile61_0 : Holds moveAndRange 3904 3936 :=
  @SpaceCensus.CensusTable.tile moveAndRange 3904 32 (by kernel_check_true)

private theorem tile61_1 : Holds moveAndRange 3936 3968 :=
  @SpaceCensus.CensusTable.tile moveAndRange 3936 32 (by kernel_check_true)

theorem movesRange61 : Holds moveAndRange 3904 3968 :=
  (SpaceCensus.CensusTable.join tile61_0 tile61_1)

private theorem tile62_0 : Holds moveAndRange 3968 4000 :=
  @SpaceCensus.CensusTable.tile moveAndRange 3968 32 (by kernel_check_true)

private theorem tile62_1 : Holds moveAndRange 4000 4032 :=
  @SpaceCensus.CensusTable.tile moveAndRange 4000 32 (by kernel_check_true)

theorem movesRange62 : Holds moveAndRange 3968 4032 :=
  (SpaceCensus.CensusTable.join tile62_0 tile62_1)

private theorem tile63_0 : Holds moveAndRange 4032 4064 :=
  @SpaceCensus.CensusTable.tile moveAndRange 4032 32 (by kernel_check_true)

private theorem tile63_1 : Holds moveAndRange 4064 4096 :=
  @SpaceCensus.CensusTable.tile moveAndRange 4064 32 (by kernel_check_true)

theorem movesRange63 : Holds moveAndRange 4032 4096 :=
  (SpaceCensus.CensusTable.join tile63_0 tile63_1)

end Levine.RankThreeLowCharts.Chart0
