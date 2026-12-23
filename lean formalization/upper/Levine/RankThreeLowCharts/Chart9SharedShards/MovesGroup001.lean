import Levine.RankThreeLowCharts.Chart9SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart9
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 11796 11828 :=
  @SpaceCensus.CensusTable.tile moveAndRange 11796 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 11828 11860 :=
  @SpaceCensus.CensusTable.tile moveAndRange 11828 32 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 11796 11860 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

private theorem tile5_0 : Holds moveAndRange 11860 11892 :=
  @SpaceCensus.CensusTable.tile moveAndRange 11860 32 (by kernel_check_true)

private theorem tile5_1 : Holds moveAndRange 11892 11924 :=
  @SpaceCensus.CensusTable.tile moveAndRange 11892 32 (by kernel_check_true)

theorem movesRange5 : Holds moveAndRange 11860 11924 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

private theorem tile6_0 : Holds moveAndRange 11924 11956 :=
  @SpaceCensus.CensusTable.tile moveAndRange 11924 32 (by kernel_check_true)

private theorem tile6_1 : Holds moveAndRange 11956 11988 :=
  @SpaceCensus.CensusTable.tile moveAndRange 11956 32 (by kernel_check_true)

theorem movesRange6 : Holds moveAndRange 11924 11988 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

private theorem tile7_0 : Holds moveAndRange 11988 12020 :=
  @SpaceCensus.CensusTable.tile moveAndRange 11988 32 (by kernel_check_true)

private theorem tile7_1 : Holds moveAndRange 12020 12052 :=
  @SpaceCensus.CensusTable.tile moveAndRange 12020 32 (by kernel_check_true)

theorem movesRange7 : Holds moveAndRange 11988 12052 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

end Levine.RankThreeLowCharts.Chart9
