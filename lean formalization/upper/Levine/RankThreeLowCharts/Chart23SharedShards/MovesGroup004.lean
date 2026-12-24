import Levine.RankThreeLowCharts.Chart23SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart23
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile16_0 : Holds moveAndRange 15816 15848 :=
  @SpaceCensus.CensusTable.tile moveAndRange 15816 32 (by kernel_check_true)

private theorem tile16_1 : Holds moveAndRange 15848 15880 :=
  @SpaceCensus.CensusTable.tile moveAndRange 15848 32 (by kernel_check_true)

theorem movesRange16 : Holds moveAndRange 15816 15880 :=
  (SpaceCensus.CensusTable.join tile16_0 tile16_1)

private theorem tile17_0 : Holds moveAndRange 15880 15912 :=
  @SpaceCensus.CensusTable.tile moveAndRange 15880 32 (by kernel_check_true)

private theorem tile17_1 : Holds moveAndRange 15912 15944 :=
  @SpaceCensus.CensusTable.tile moveAndRange 15912 32 (by kernel_check_true)

theorem movesRange17 : Holds moveAndRange 15880 15944 :=
  (SpaceCensus.CensusTable.join tile17_0 tile17_1)

private theorem tile18_0 : Holds moveAndRange 15944 15976 :=
  @SpaceCensus.CensusTable.tile moveAndRange 15944 32 (by kernel_check_true)

private theorem tile18_1 : Holds moveAndRange 15976 16008 :=
  @SpaceCensus.CensusTable.tile moveAndRange 15976 32 (by kernel_check_true)

theorem movesRange18 : Holds moveAndRange 15944 16008 :=
  (SpaceCensus.CensusTable.join tile18_0 tile18_1)

private theorem tile19_0 : Holds moveAndRange 16008 16040 :=
  @SpaceCensus.CensusTable.tile moveAndRange 16008 32 (by kernel_check_true)

private theorem tile19_1 : Holds moveAndRange 16040 16072 :=
  @SpaceCensus.CensusTable.tile moveAndRange 16040 32 (by kernel_check_true)

theorem movesRange19 : Holds moveAndRange 16008 16072 :=
  (SpaceCensus.CensusTable.join tile19_0 tile19_1)

end Levine.RankThreeLowCharts.Chart23
