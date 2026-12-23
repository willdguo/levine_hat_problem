import Levine.RankThreeLowCharts.Chart372SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart372
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile8_0 : Holds moveAndRange 64879 64911 :=
  @SpaceCensus.CensusTable.tile moveAndRange 64879 32 (by kernel_check_true)

private theorem tile8_1 : Holds moveAndRange 64911 64943 :=
  @SpaceCensus.CensusTable.tile moveAndRange 64911 32 (by kernel_check_true)

theorem movesRange8 : Holds moveAndRange 64879 64943 :=
  (SpaceCensus.CensusTable.join tile8_0 tile8_1)

private theorem tile9_0 : Holds moveAndRange 64943 64975 :=
  @SpaceCensus.CensusTable.tile moveAndRange 64943 32 (by kernel_check_true)

private theorem tile9_1 : Holds moveAndRange 64975 65007 :=
  @SpaceCensus.CensusTable.tile moveAndRange 64975 32 (by kernel_check_true)

theorem movesRange9 : Holds moveAndRange 64943 65007 :=
  (SpaceCensus.CensusTable.join tile9_0 tile9_1)

private theorem tile10_0 : Holds moveAndRange 65007 65039 :=
  @SpaceCensus.CensusTable.tile moveAndRange 65007 32 (by kernel_check_true)

private theorem tile10_1 : Holds moveAndRange 65039 65071 :=
  @SpaceCensus.CensusTable.tile moveAndRange 65039 32 (by kernel_check_true)

theorem movesRange10 : Holds moveAndRange 65007 65071 :=
  (SpaceCensus.CensusTable.join tile10_0 tile10_1)

private theorem tile11_0 : Holds moveAndRange 65071 65103 :=
  @SpaceCensus.CensusTable.tile moveAndRange 65071 32 (by kernel_check_true)

private theorem tile11_1 : Holds moveAndRange 65103 65135 :=
  @SpaceCensus.CensusTable.tile moveAndRange 65103 32 (by kernel_check_true)

theorem movesRange11 : Holds moveAndRange 65071 65135 :=
  (SpaceCensus.CensusTable.join tile11_0 tile11_1)

end Levine.RankThreeLowCharts.Chart372
