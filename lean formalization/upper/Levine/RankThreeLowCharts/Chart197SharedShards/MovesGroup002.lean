import Levine.RankThreeLowCharts.Chart197SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart197
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile8_0 : Holds moveAndRange 44897 44929 :=
  @SpaceCensus.CensusTable.tile moveAndRange 44897 32 (by kernel_check_true)

private theorem tile8_1 : Holds moveAndRange 44929 44961 :=
  @SpaceCensus.CensusTable.tile moveAndRange 44929 32 (by kernel_check_true)

theorem movesRange8 : Holds moveAndRange 44897 44961 :=
  (SpaceCensus.CensusTable.join tile8_0 tile8_1)

private theorem tile9_0 : Holds moveAndRange 44961 44993 :=
  @SpaceCensus.CensusTable.tile moveAndRange 44961 32 (by kernel_check_true)

private theorem tile9_1 : Holds moveAndRange 44993 45025 :=
  @SpaceCensus.CensusTable.tile moveAndRange 44993 32 (by kernel_check_true)

theorem movesRange9 : Holds moveAndRange 44961 45025 :=
  (SpaceCensus.CensusTable.join tile9_0 tile9_1)

private theorem tile10_0 : Holds moveAndRange 45025 45057 :=
  @SpaceCensus.CensusTable.tile moveAndRange 45025 32 (by kernel_check_true)

private theorem tile10_1 : Holds moveAndRange 45057 45089 :=
  @SpaceCensus.CensusTable.tile moveAndRange 45057 32 (by kernel_check_true)

theorem movesRange10 : Holds moveAndRange 45025 45089 :=
  (SpaceCensus.CensusTable.join tile10_0 tile10_1)

private theorem tile11_0 : Holds moveAndRange 45089 45121 :=
  @SpaceCensus.CensusTable.tile moveAndRange 45089 32 (by kernel_check_true)

private theorem tile11_1 : Holds moveAndRange 45121 45153 :=
  @SpaceCensus.CensusTable.tile moveAndRange 45121 32 (by kernel_check_true)

theorem movesRange11 : Holds moveAndRange 45089 45153 :=
  (SpaceCensus.CensusTable.join tile11_0 tile11_1)

end Levine.RankThreeLowCharts.Chart197
