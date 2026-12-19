import Levine.RankThreeLowCharts.Unsigned
import Levine.RankThreeLowCharts.Replay1042
import Levine.RankThreeLowCharts.Replay1045
import Levine.RankThreeLowCharts.Replay1046
import Levine.RankThreeLowCharts.Replay1047
import Levine.RankThreeLowCharts.Replay1058
import Levine.RankThreeLowCharts.Replay1061
import Levine.RankThreeLowCharts.Replay1062
import Levine.RankThreeLowCharts.Replay1065
import Levine.RankThreeLowCharts.Replay1066
import Levine.RankThreeLowCharts.Replay1115
import Levine.RankThreeLowCharts.Replay1117
import Levine.RankThreeLowCharts.Replay1121

namespace Levine.RankThreeLowCharts

open MiddleRankIndex SpaceCensus
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem checked1042 : PhysicalChartRanks.Checked (Archive.basis 3 1042) :=
  unsigned 1042 (by decide) row1042 (by kernel_check_true) tags1042 replay1042

theorem checked1045 : PhysicalChartRanks.Checked (Archive.basis 3 1045) :=
  unsigned 1045 (by decide) row1045 (by kernel_check_true) tags1045 replay1045

theorem checked1046 : PhysicalChartRanks.Checked (Archive.basis 3 1046) :=
  unsigned 1046 (by decide) row1046 (by kernel_check_true) tags1046 replay1046

theorem checked1047 : PhysicalChartRanks.Checked (Archive.basis 3 1047) :=
  unsigned 1047 (by decide) row1047 (by kernel_check_true) tags1047 replay1047

theorem checked1058 : PhysicalChartRanks.Checked (Archive.basis 3 1058) :=
  unsigned 1058 (by decide) row1058 (by kernel_check_true) tags1058 replay1058

theorem checked1061 : PhysicalChartRanks.Checked (Archive.basis 3 1061) :=
  unsigned 1061 (by decide) row1061 (by kernel_check_true) tags1061 replay1061

theorem checked1062 : PhysicalChartRanks.Checked (Archive.basis 3 1062) :=
  unsigned 1062 (by decide) row1062 (by kernel_check_true) tags1062 replay1062

theorem checked1065 : PhysicalChartRanks.Checked (Archive.basis 3 1065) :=
  unsigned 1065 (by decide) row1065 (by kernel_check_true) tags1065 replay1065

theorem checked1066 : PhysicalChartRanks.Checked (Archive.basis 3 1066) :=
  unsigned 1066 (by decide) row1066 (by kernel_check_true) tags1066 replay1066

theorem checked1115 : PhysicalChartRanks.Checked (Archive.basis 3 1115) :=
  unsigned 1115 (by decide) row1115 (by kernel_check_true) tags1115 replay1115

theorem checked1117 : PhysicalChartRanks.Checked (Archive.basis 3 1117) :=
  unsigned 1117 (by decide) row1117 (by kernel_check_true) tags1117 replay1117

theorem checked1121 : PhysicalChartRanks.Checked (Archive.basis 3 1121) :=
  unsigned 1121 (by decide) row1121 (by kernel_check_true) tags1121 replay1121

def verifiedUnsigned17 : Verified 3 := Verified.ofList [
  Verified.single checked1042,
  Verified.single checked1045,
  Verified.single checked1046,
  Verified.single checked1047,
  Verified.single checked1058,
  Verified.single checked1061,
  Verified.single checked1062,
  Verified.single checked1065,
  Verified.single checked1066,
  Verified.single checked1115,
  Verified.single checked1117,
  Verified.single checked1121]

end Levine.RankThreeLowCharts
