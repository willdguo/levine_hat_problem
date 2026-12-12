import Levine.RankThreeLowCharts.Bridge
import Levine.RankThreeLowCharts.Replay1169
import Levine.RankThreeLowCharts.Replay1175
import Levine.RankThreeLowCharts.Replay1181
import Levine.RankThreeLowCharts.Replay1182
import Levine.RankThreeLowCharts.Replay1183
import Levine.RankThreeLowCharts.Replay1184
import Levine.RankThreeLowCharts.Replay1185
import Levine.RankThreeLowCharts.Replay1186
import Levine.RankThreeLowCharts.Replay1191
import Levine.RankThreeLowCharts.Replay1192
import Levine.RankThreeLowCharts.Replay1193
import Levine.RankThreeLowCharts.Replay1194

namespace Levine.RankThreeLowCharts

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem result1169 : Row 1169 :=
  of_replay 1169 (by decide) row1169 (some index1169) (by kernel_check_true) tags1169 replay1169

private theorem result1175 : Row 1175 :=
  of_replay 1175 (by decide) row1175 (some index1175) (by kernel_check_true) tags1175 replay1175

private theorem result1181 : Row 1181 :=
  of_replay 1181 (by decide) row1181 none (by kernel_check_true) tags1181 replay1181

private theorem result1182 : Row 1182 :=
  of_replay 1182 (by decide) row1182 none (by kernel_check_true) tags1182 replay1182

private theorem result1183 : Row 1183 :=
  of_replay 1183 (by decide) row1183 (some index1183) (by kernel_check_true) tags1183 replay1183

private theorem result1184 : Row 1184 :=
  of_replay 1184 (by decide) row1184 none (by kernel_check_true) tags1184 replay1184

private theorem result1185 : Row 1185 :=
  of_replay 1185 (by decide) row1185 none (by kernel_check_true) tags1185 replay1185

private theorem result1186 : Row 1186 :=
  of_replay 1186 (by decide) row1186 none (by kernel_check_true) tags1186 replay1186

private theorem result1191 : Row 1191 :=
  of_replay 1191 (by decide) row1191 none (by kernel_check_true) tags1191 replay1191

private theorem result1192 : Row 1192 :=
  of_replay 1192 (by decide) row1192 none (by kernel_check_true) tags1192 replay1192

private theorem result1193 : Row 1193 :=
  of_replay 1193 (by decide) row1193 (some index1193) (by kernel_check_true) tags1193 replay1193

private theorem result1194 : Row 1194 :=
  of_replay 1194 (by decide) row1194 (some index1194) (by kernel_check_true) tags1194 replay1194

def keys49 : List ℕ := [1169, 1175, 1181, 1182, 1183, 1184, 1185, 1186, 1191, 1192, 1193, 1194]

theorem rows49 : Rows keys49 :=
  (cons result1169 (cons result1175 (cons result1181 (cons result1182 (cons result1183 (cons result1184 (cons result1185 (cons result1186 (cons result1191 (cons result1192 (cons result1193 (cons result1194 empty))))))))))))

end Levine.RankThreeLowCharts
