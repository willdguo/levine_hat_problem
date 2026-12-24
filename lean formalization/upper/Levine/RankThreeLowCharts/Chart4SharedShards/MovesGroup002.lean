import Levine.RankThreeLowCharts.Chart4SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart4
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile8_0 : Holds moveAndRange 8859 8891 :=
  @SpaceCensus.CensusTable.tile moveAndRange 8859 32 (by kernel_check_true)

private theorem tile8_1 : Holds moveAndRange 8891 8923 :=
  @SpaceCensus.CensusTable.tile moveAndRange 8891 32 (by kernel_check_true)

theorem movesRange8 : Holds moveAndRange 8859 8923 :=
  (SpaceCensus.CensusTable.join tile8_0 tile8_1)

private theorem tile9_0 : Holds moveAndRange 8923 8955 :=
  @SpaceCensus.CensusTable.tile moveAndRange 8923 32 (by kernel_check_true)

private theorem tile9_1 : Holds moveAndRange 8955 8987 :=
  @SpaceCensus.CensusTable.tile moveAndRange 8955 32 (by kernel_check_true)

theorem movesRange9 : Holds moveAndRange 8923 8987 :=
  (SpaceCensus.CensusTable.join tile9_0 tile9_1)

private theorem tile10_0 : Holds moveAndRange 8987 9019 :=
  @SpaceCensus.CensusTable.tile moveAndRange 8987 32 (by kernel_check_true)

private theorem tile10_1 : Holds moveAndRange 9019 9051 :=
  @SpaceCensus.CensusTable.tile moveAndRange 9019 32 (by kernel_check_true)

theorem movesRange10 : Holds moveAndRange 8987 9051 :=
  (SpaceCensus.CensusTable.join tile10_0 tile10_1)

private theorem tile11_0 : Holds moveAndRange 9051 9083 :=
  @SpaceCensus.CensusTable.tile moveAndRange 9051 32 (by kernel_check_true)

private theorem tile11_1 : Holds moveAndRange 9083 9115 :=
  @SpaceCensus.CensusTable.tile moveAndRange 9083 32 (by kernel_check_true)

theorem movesRange11 : Holds moveAndRange 9051 9115 :=
  (SpaceCensus.CensusTable.join tile11_0 tile11_1)

end Levine.RankThreeLowCharts.Chart4
