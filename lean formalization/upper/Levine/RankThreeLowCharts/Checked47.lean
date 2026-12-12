import Levine.RankThreeLowCharts.Bridge
import Levine.RankThreeLowCharts.Replay1065
import Levine.RankThreeLowCharts.Replay1066
import Levine.RankThreeLowCharts.Replay1075
import Levine.RankThreeLowCharts.Replay1082
import Levine.RankThreeLowCharts.Replay1086
import Levine.RankThreeLowCharts.Replay1087
import Levine.RankThreeLowCharts.Replay1092
import Levine.RankThreeLowCharts.Replay1093
import Levine.RankThreeLowCharts.Replay1115
import Levine.RankThreeLowCharts.Replay1116
import Levine.RankThreeLowCharts.Replay1117
import Levine.RankThreeLowCharts.Replay1118

namespace Levine.RankThreeLowCharts

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem result1065 : Row 1065 :=
  of_replay 1065 (by decide) row1065 none (by kernel_check_true) tags1065 replay1065

private theorem result1066 : Row 1066 :=
  of_replay 1066 (by decide) row1066 none (by kernel_check_true) tags1066 replay1066

private theorem result1075 : Row 1075 :=
  of_replay 1075 (by decide) row1075 (some index1075) (by kernel_check_true) tags1075 replay1075

private theorem result1082 : Row 1082 :=
  of_replay 1082 (by decide) row1082 (some index1082) (by kernel_check_true) tags1082 replay1082

private theorem result1086 : Row 1086 :=
  of_replay 1086 (by decide) row1086 (some index1086) (by kernel_check_true) tags1086 replay1086

private theorem result1087 : Row 1087 :=
  of_replay 1087 (by decide) row1087 (some index1087) (by kernel_check_true) tags1087 replay1087

private theorem result1092 : Row 1092 :=
  of_replay 1092 (by decide) row1092 (some index1092) (by kernel_check_true) tags1092 replay1092

private theorem result1093 : Row 1093 :=
  of_replay 1093 (by decide) row1093 (some index1093) (by kernel_check_true) tags1093 replay1093

private theorem result1115 : Row 1115 :=
  of_replay 1115 (by decide) row1115 none (by kernel_check_true) tags1115 replay1115

private theorem result1116 : Row 1116 :=
  of_replay 1116 (by decide) row1116 (some index1116) (by kernel_check_true) tags1116 replay1116

private theorem result1117 : Row 1117 :=
  of_replay 1117 (by decide) row1117 none (by kernel_check_true) tags1117 replay1117

private theorem result1118 : Row 1118 :=
  of_replay 1118 (by decide) row1118 (some index1118) (by kernel_check_true) tags1118 replay1118

def keys47 : List ℕ := [1065, 1066, 1075, 1082, 1086, 1087, 1092, 1093, 1115, 1116, 1117, 1118]

theorem rows47 : Rows keys47 :=
  (cons result1065 (cons result1066 (cons result1075 (cons result1082 (cons result1086 (cons result1087 (cons result1092 (cons result1093 (cons result1115 (cons result1116 (cons result1117 (cons result1118 empty))))))))))))

end Levine.RankThreeLowCharts
