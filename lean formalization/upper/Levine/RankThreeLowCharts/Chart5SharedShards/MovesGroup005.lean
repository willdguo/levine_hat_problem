import Levine.RankThreeLowCharts.Chart5SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart5
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile20_0 : Holds moveAndRange 10844 10876 :=
  @SpaceCensus.CensusTable.tile moveAndRange 10844 32 (by kernel_check_true)

private theorem tile20_1 : Holds moveAndRange 10876 10908 :=
  @SpaceCensus.CensusTable.tile moveAndRange 10876 32 (by kernel_check_true)

theorem movesRange20 : Holds moveAndRange 10844 10908 :=
  (SpaceCensus.CensusTable.join tile20_0 tile20_1)

private theorem tile21_0 : Holds moveAndRange 10908 10940 :=
  @SpaceCensus.CensusTable.tile moveAndRange 10908 32 (by kernel_check_true)

private theorem tile21_1 : Holds moveAndRange 10940 10972 :=
  @SpaceCensus.CensusTable.tile moveAndRange 10940 32 (by kernel_check_true)

theorem movesRange21 : Holds moveAndRange 10908 10972 :=
  (SpaceCensus.CensusTable.join tile21_0 tile21_1)

private theorem tile22_0 : Holds moveAndRange 10972 11004 :=
  @SpaceCensus.CensusTable.tile moveAndRange 10972 32 (by kernel_check_true)

private theorem tile22_1 : Holds moveAndRange 11004 11036 :=
  @SpaceCensus.CensusTable.tile moveAndRange 11004 32 (by kernel_check_true)

theorem movesRange22 : Holds moveAndRange 10972 11036 :=
  (SpaceCensus.CensusTable.join tile22_0 tile22_1)

private theorem tile23_0 : Holds moveAndRange 11036 11054 :=
  @SpaceCensus.CensusTable.tile moveAndRange 11036 18 (by kernel_check_true)

theorem movesRange23 : Holds moveAndRange 11036 11054 :=
  tile23_0

end Levine.RankThreeLowCharts.Chart5
