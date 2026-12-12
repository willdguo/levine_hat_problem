import Levine.RankThreeLowCharts.Bridge
import Levine.RankThreeLowCharts.Replay0235
import Levine.RankThreeLowCharts.Replay0236
import Levine.RankThreeLowCharts.Replay0237
import Levine.RankThreeLowCharts.Replay0238
import Levine.RankThreeLowCharts.Replay0239
import Levine.RankThreeLowCharts.Replay0240
import Levine.RankThreeLowCharts.Replay0241
import Levine.RankThreeLowCharts.Replay0242
import Levine.RankThreeLowCharts.Replay0243
import Levine.RankThreeLowCharts.Replay0244
import Levine.RankThreeLowCharts.Replay0245
import Levine.RankThreeLowCharts.Replay0247

namespace Levine.RankThreeLowCharts

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem result235 : Row 235 :=
  of_replay 235 (by decide) row235 (some index235) (by kernel_check_true) tags235 replay235

private theorem result236 : Row 236 :=
  of_replay 236 (by decide) row236 (some index236) (by kernel_check_true) tags236 replay236

private theorem result237 : Row 237 :=
  of_replay 237 (by decide) row237 none (by kernel_check_true) tags237 replay237

private theorem result238 : Row 238 :=
  of_replay 238 (by decide) row238 none (by kernel_check_true) tags238 replay238

private theorem result239 : Row 239 :=
  of_replay 239 (by decide) row239 (some index239) (by kernel_check_true) tags239 replay239

private theorem result240 : Row 240 :=
  of_replay 240 (by decide) row240 none (by kernel_check_true) tags240 replay240

private theorem result241 : Row 241 :=
  of_replay 241 (by decide) row241 (some index241) (by kernel_check_true) tags241 replay241

private theorem result242 : Row 242 :=
  of_replay 242 (by decide) row242 (some index242) (by kernel_check_true) tags242 replay242

private theorem result243 : Row 243 :=
  of_replay 243 (by decide) row243 none (by kernel_check_true) tags243 replay243

private theorem result244 : Row 244 :=
  of_replay 244 (by decide) row244 none (by kernel_check_true) tags244 replay244

private theorem result245 : Row 245 :=
  of_replay 245 (by decide) row245 (some index245) (by kernel_check_true) tags245 replay245

private theorem result247 : Row 247 :=
  of_replay 247 (by decide) row247 none (by kernel_check_true) tags247 replay247

def keys13 : List ℕ := [235, 236, 237, 238, 239, 240, 241, 242, 243, 244, 245, 247]

theorem rows13 : Rows keys13 :=
  (cons result235 (cons result236 (cons result237 (cons result238 (cons result239 (cons result240 (cons result241 (cons result242 (cons result243 (cons result244 (cons result245 (cons result247 empty))))))))))))

end Levine.RankThreeLowCharts
