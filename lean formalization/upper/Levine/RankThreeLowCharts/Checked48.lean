import Levine.RankThreeLowCharts.Bridge
import Levine.RankThreeLowCharts.Replay1119
import Levine.RankThreeLowCharts.Replay1121
import Levine.RankThreeLowCharts.Replay1138
import Levine.RankThreeLowCharts.Replay1139
import Levine.RankThreeLowCharts.Replay1142
import Levine.RankThreeLowCharts.Replay1145
import Levine.RankThreeLowCharts.Replay1150
import Levine.RankThreeLowCharts.Replay1151
import Levine.RankThreeLowCharts.Replay1152
import Levine.RankThreeLowCharts.Replay1160
import Levine.RankThreeLowCharts.Replay1165
import Levine.RankThreeLowCharts.Replay1166

namespace Levine.RankThreeLowCharts

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem result1119 : Row 1119 :=
  of_replay 1119 (by decide) row1119 (some index1119) (by kernel_check_true) tags1119 replay1119

private theorem result1121 : Row 1121 :=
  of_replay 1121 (by decide) row1121 none (by kernel_check_true) tags1121 replay1121

private theorem result1138 : Row 1138 :=
  of_replay 1138 (by decide) row1138 (some index1138) (by kernel_check_true) tags1138 replay1138

private theorem result1139 : Row 1139 :=
  of_replay 1139 (by decide) row1139 (some index1139) (by kernel_check_true) tags1139 replay1139

private theorem result1142 : Row 1142 :=
  of_replay 1142 (by decide) row1142 (some index1142) (by kernel_check_true) tags1142 replay1142

private theorem result1145 : Row 1145 :=
  of_replay 1145 (by decide) row1145 (some index1145) (by kernel_check_true) tags1145 replay1145

private theorem result1150 : Row 1150 :=
  of_replay 1150 (by decide) row1150 (some index1150) (by kernel_check_true) tags1150 replay1150

private theorem result1151 : Row 1151 :=
  of_replay 1151 (by decide) row1151 none (by kernel_check_true) tags1151 replay1151

private theorem result1152 : Row 1152 :=
  of_replay 1152 (by decide) row1152 (some index1152) (by kernel_check_true) tags1152 replay1152

private theorem result1160 : Row 1160 :=
  of_replay 1160 (by decide) row1160 (some index1160) (by kernel_check_true) tags1160 replay1160

private theorem result1165 : Row 1165 :=
  of_replay 1165 (by decide) row1165 (some index1165) (by kernel_check_true) tags1165 replay1165

private theorem result1166 : Row 1166 :=
  of_replay 1166 (by decide) row1166 (some index1166) (by kernel_check_true) tags1166 replay1166

def keys48 : List ℕ := [1119, 1121, 1138, 1139, 1142, 1145, 1150, 1151, 1152, 1160, 1165, 1166]

theorem rows48 : Rows keys48 :=
  (cons result1119 (cons result1121 (cons result1138 (cons result1139 (cons result1142 (cons result1145 (cons result1150 (cons result1151 (cons result1152 (cons result1160 (cons result1165 (cons result1166 empty))))))))))))

end Levine.RankThreeLowCharts
