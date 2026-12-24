import Levine.RankThreeLowCharts.Chart2SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart2
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile20_0 : Holds moveAndRange 7765 7797 :=
  @SpaceCensus.CensusTable.tile moveAndRange 7765 32 (by kernel_check_true)

private theorem tile20_1 : Holds moveAndRange 7797 7829 :=
  @SpaceCensus.CensusTable.tile moveAndRange 7797 32 (by kernel_check_true)

theorem movesRange20 : Holds moveAndRange 7765 7829 :=
  (SpaceCensus.CensusTable.join tile20_0 tile20_1)

private theorem tile21_0 : Holds moveAndRange 7829 7861 :=
  @SpaceCensus.CensusTable.tile moveAndRange 7829 32 (by kernel_check_true)

private theorem tile21_1 : Holds moveAndRange 7861 7893 :=
  @SpaceCensus.CensusTable.tile moveAndRange 7861 32 (by kernel_check_true)

theorem movesRange21 : Holds moveAndRange 7829 7893 :=
  (SpaceCensus.CensusTable.join tile21_0 tile21_1)

private theorem tile22_0 : Holds moveAndRange 7893 7925 :=
  @SpaceCensus.CensusTable.tile moveAndRange 7893 32 (by kernel_check_true)

private theorem tile22_1 : Holds moveAndRange 7925 7957 :=
  @SpaceCensus.CensusTable.tile moveAndRange 7925 32 (by kernel_check_true)

theorem movesRange22 : Holds moveAndRange 7893 7957 :=
  (SpaceCensus.CensusTable.join tile22_0 tile22_1)

private theorem tile23_0 : Holds moveAndRange 7957 7989 :=
  @SpaceCensus.CensusTable.tile moveAndRange 7957 32 (by kernel_check_true)

private theorem tile23_1 : Holds moveAndRange 7989 8021 :=
  @SpaceCensus.CensusTable.tile moveAndRange 7989 32 (by kernel_check_true)

theorem movesRange23 : Holds moveAndRange 7957 8021 :=
  (SpaceCensus.CensusTable.join tile23_0 tile23_1)

end Levine.RankThreeLowCharts.Chart2
