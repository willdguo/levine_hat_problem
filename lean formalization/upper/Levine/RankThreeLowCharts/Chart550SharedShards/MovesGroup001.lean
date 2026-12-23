import Levine.RankThreeLowCharts.Chart550SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart550
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 83614 83646 :=
  @SpaceCensus.CensusTable.tile moveAndRange 83614 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 83646 83678 :=
  @SpaceCensus.CensusTable.tile moveAndRange 83646 32 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 83614 83678 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

private theorem tile5_0 : Holds moveAndRange 83678 83710 :=
  @SpaceCensus.CensusTable.tile moveAndRange 83678 32 (by kernel_check_true)

private theorem tile5_1 : Holds moveAndRange 83710 83742 :=
  @SpaceCensus.CensusTable.tile moveAndRange 83710 32 (by kernel_check_true)

theorem movesRange5 : Holds moveAndRange 83678 83742 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

private theorem tile6_0 : Holds moveAndRange 83742 83747 :=
  @SpaceCensus.CensusTable.tile moveAndRange 83742 5 (by kernel_check_true)

theorem movesRange6 : Holds moveAndRange 83742 83747 :=
  tile6_0

end Levine.RankThreeLowCharts.Chart550
