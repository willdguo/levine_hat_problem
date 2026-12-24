import Levine.RankThreeLowCharts.Chart0SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart0
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile44_0 : Holds moveAndRange 2816 2848 :=
  @SpaceCensus.CensusTable.tile moveAndRange 2816 32 (by kernel_check_true)

private theorem tile44_1 : Holds moveAndRange 2848 2880 :=
  @SpaceCensus.CensusTable.tile moveAndRange 2848 32 (by kernel_check_true)

theorem movesRange44 : Holds moveAndRange 2816 2880 :=
  (SpaceCensus.CensusTable.join tile44_0 tile44_1)

private theorem tile45_0 : Holds moveAndRange 2880 2912 :=
  @SpaceCensus.CensusTable.tile moveAndRange 2880 32 (by kernel_check_true)

private theorem tile45_1 : Holds moveAndRange 2912 2944 :=
  @SpaceCensus.CensusTable.tile moveAndRange 2912 32 (by kernel_check_true)

theorem movesRange45 : Holds moveAndRange 2880 2944 :=
  (SpaceCensus.CensusTable.join tile45_0 tile45_1)

private theorem tile46_0 : Holds moveAndRange 2944 2976 :=
  @SpaceCensus.CensusTable.tile moveAndRange 2944 32 (by kernel_check_true)

private theorem tile46_1 : Holds moveAndRange 2976 3008 :=
  @SpaceCensus.CensusTable.tile moveAndRange 2976 32 (by kernel_check_true)

theorem movesRange46 : Holds moveAndRange 2944 3008 :=
  (SpaceCensus.CensusTable.join tile46_0 tile46_1)

private theorem tile47_0 : Holds moveAndRange 3008 3040 :=
  @SpaceCensus.CensusTable.tile moveAndRange 3008 32 (by kernel_check_true)

private theorem tile47_1 : Holds moveAndRange 3040 3072 :=
  @SpaceCensus.CensusTable.tile moveAndRange 3040 32 (by kernel_check_true)

theorem movesRange47 : Holds moveAndRange 3008 3072 :=
  (SpaceCensus.CensusTable.join tile47_0 tile47_1)

end Levine.RankThreeLowCharts.Chart0
