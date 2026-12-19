import Levine.RankThreeLowCharts.Unsigned
import Levine.RankThreeLowCharts.Replay0829
import Levine.RankThreeLowCharts.Replay0832
import Levine.RankThreeLowCharts.Replay0854
import Levine.RankThreeLowCharts.Replay0881
import Levine.RankThreeLowCharts.Replay0922
import Levine.RankThreeLowCharts.Replay0923
import Levine.RankThreeLowCharts.Replay0994
import Levine.RankThreeLowCharts.Replay1023
import Levine.RankThreeLowCharts.Replay1031
import Levine.RankThreeLowCharts.Replay1032
import Levine.RankThreeLowCharts.Replay1038
import Levine.RankThreeLowCharts.Replay1041

namespace Levine.RankThreeLowCharts

open MiddleRankIndex SpaceCensus
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem checked829 : PhysicalChartRanks.Checked (Archive.basis 3 829) :=
  unsigned 829 (by decide) row829 (by kernel_check_true) tags829 replay829

theorem checked832 : PhysicalChartRanks.Checked (Archive.basis 3 832) :=
  unsigned 832 (by decide) row832 (by kernel_check_true) tags832 replay832

theorem checked854 : PhysicalChartRanks.Checked (Archive.basis 3 854) :=
  unsigned 854 (by decide) row854 (by kernel_check_true) tags854 replay854

theorem checked881 : PhysicalChartRanks.Checked (Archive.basis 3 881) :=
  unsigned 881 (by decide) row881 (by kernel_check_true) tags881 replay881

theorem checked922 : PhysicalChartRanks.Checked (Archive.basis 3 922) :=
  unsigned 922 (by decide) row922 (by kernel_check_true) tags922 replay922

theorem checked923 : PhysicalChartRanks.Checked (Archive.basis 3 923) :=
  unsigned 923 (by decide) row923 (by kernel_check_true) tags923 replay923

theorem checked994 : PhysicalChartRanks.Checked (Archive.basis 3 994) :=
  unsigned 994 (by decide) row994 (by kernel_check_true) tags994 replay994

theorem checked1023 : PhysicalChartRanks.Checked (Archive.basis 3 1023) :=
  unsigned 1023 (by decide) row1023 (by kernel_check_true) tags1023 replay1023

theorem checked1031 : PhysicalChartRanks.Checked (Archive.basis 3 1031) :=
  unsigned 1031 (by decide) row1031 (by kernel_check_true) tags1031 replay1031

theorem checked1032 : PhysicalChartRanks.Checked (Archive.basis 3 1032) :=
  unsigned 1032 (by decide) row1032 (by kernel_check_true) tags1032 replay1032

theorem checked1038 : PhysicalChartRanks.Checked (Archive.basis 3 1038) :=
  unsigned 1038 (by decide) row1038 (by kernel_check_true) tags1038 replay1038

theorem checked1041 : PhysicalChartRanks.Checked (Archive.basis 3 1041) :=
  unsigned 1041 (by decide) row1041 (by kernel_check_true) tags1041 replay1041

def verifiedUnsigned16 : Verified 3 := Verified.ofList [
  Verified.single checked829,
  Verified.single checked832,
  Verified.single checked854,
  Verified.single checked881,
  Verified.single checked922,
  Verified.single checked923,
  Verified.single checked994,
  Verified.single checked1023,
  Verified.single checked1031,
  Verified.single checked1032,
  Verified.single checked1038,
  Verified.single checked1041]

end Levine.RankThreeLowCharts
