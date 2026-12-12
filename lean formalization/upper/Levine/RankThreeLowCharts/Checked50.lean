import Levine.RankThreeLowCharts.Bridge
import Levine.RankThreeLowCharts.Replay1196
import Levine.RankThreeLowCharts.Replay1199
import Levine.RankThreeLowCharts.Replay1208
import Levine.RankThreeLowCharts.Replay1229
import Levine.RankThreeLowCharts.Replay1230
import Levine.RankThreeLowCharts.Replay1231
import Levine.RankThreeLowCharts.Replay1232
import Levine.RankThreeLowCharts.Replay1233
import Levine.RankThreeLowCharts.Replay1234
import Levine.RankThreeLowCharts.Replay1235
import Levine.RankThreeLowCharts.Replay1244
import Levine.RankThreeLowCharts.Replay1248

namespace Levine.RankThreeLowCharts

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem result1196 : Row 1196 :=
  of_replay 1196 (by decide) row1196 none (by kernel_check_true) tags1196 replay1196

private theorem result1199 : Row 1199 :=
  of_replay 1199 (by decide) row1199 none (by kernel_check_true) tags1199 replay1199

private theorem result1208 : Row 1208 :=
  of_replay 1208 (by decide) row1208 (some index1208) (by kernel_check_true) tags1208 replay1208

private theorem result1229 : Row 1229 :=
  of_replay 1229 (by decide) row1229 none (by kernel_check_true) tags1229 replay1229

private theorem result1230 : Row 1230 :=
  of_replay 1230 (by decide) row1230 none (by kernel_check_true) tags1230 replay1230

private theorem result1231 : Row 1231 :=
  of_replay 1231 (by decide) row1231 (some index1231) (by kernel_check_true) tags1231 replay1231

private theorem result1232 : Row 1232 :=
  of_replay 1232 (by decide) row1232 (some index1232) (by kernel_check_true) tags1232 replay1232

private theorem result1233 : Row 1233 :=
  of_replay 1233 (by decide) row1233 (some index1233) (by kernel_check_true) tags1233 replay1233

private theorem result1234 : Row 1234 :=
  of_replay 1234 (by decide) row1234 (some index1234) (by kernel_check_true) tags1234 replay1234

private theorem result1235 : Row 1235 :=
  of_replay 1235 (by decide) row1235 (some index1235) (by kernel_check_true) tags1235 replay1235

private theorem result1244 : Row 1244 :=
  of_replay 1244 (by decide) row1244 (some index1244) (by kernel_check_true) tags1244 replay1244

private theorem result1248 : Row 1248 :=
  of_replay 1248 (by decide) row1248 (some index1248) (by kernel_check_true) tags1248 replay1248

def keys50 : List ℕ := [1196, 1199, 1208, 1229, 1230, 1231, 1232, 1233, 1234, 1235, 1244, 1248]

theorem rows50 : Rows keys50 :=
  (cons result1196 (cons result1199 (cons result1208 (cons result1229 (cons result1230 (cons result1231 (cons result1232 (cons result1233 (cons result1234 (cons result1235 (cons result1244 (cons result1248 empty))))))))))))

end Levine.RankThreeLowCharts
