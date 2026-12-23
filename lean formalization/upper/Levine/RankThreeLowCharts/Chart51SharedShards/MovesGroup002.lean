import Levine.RankThreeLowCharts.Chart51SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart51
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile8_0 : Holds moveAndRange 20816 20848 :=
  @SpaceCensus.CensusTable.tile moveAndRange 20816 32 (by kernel_check_true)

private theorem tile8_1 : Holds moveAndRange 20848 20880 :=
  @SpaceCensus.CensusTable.tile moveAndRange 20848 32 (by kernel_check_true)

theorem movesRange8 : Holds moveAndRange 20816 20880 :=
  (SpaceCensus.CensusTable.join tile8_0 tile8_1)

private theorem tile9_0 : Holds moveAndRange 20880 20912 :=
  @SpaceCensus.CensusTable.tile moveAndRange 20880 32 (by kernel_check_true)

private theorem tile9_1 : Holds moveAndRange 20912 20944 :=
  @SpaceCensus.CensusTable.tile moveAndRange 20912 32 (by kernel_check_true)

theorem movesRange9 : Holds moveAndRange 20880 20944 :=
  (SpaceCensus.CensusTable.join tile9_0 tile9_1)

private theorem tile10_0 : Holds moveAndRange 20944 20976 :=
  @SpaceCensus.CensusTable.tile moveAndRange 20944 32 (by kernel_check_true)

private theorem tile10_1 : Holds moveAndRange 20976 21008 :=
  @SpaceCensus.CensusTable.tile moveAndRange 20976 32 (by kernel_check_true)

theorem movesRange10 : Holds moveAndRange 20944 21008 :=
  (SpaceCensus.CensusTable.join tile10_0 tile10_1)

private theorem tile11_0 : Holds moveAndRange 21008 21040 :=
  @SpaceCensus.CensusTable.tile moveAndRange 21008 32 (by kernel_check_true)

private theorem tile11_1 : Holds moveAndRange 21040 21072 :=
  @SpaceCensus.CensusTable.tile moveAndRange 21040 32 (by kernel_check_true)

theorem movesRange11 : Holds moveAndRange 21008 21072 :=
  (SpaceCensus.CensusTable.join tile11_0 tile11_1)

end Levine.RankThreeLowCharts.Chart51
