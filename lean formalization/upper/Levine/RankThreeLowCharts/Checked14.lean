import Levine.RankThreeLowCharts.Bridge
import Levine.RankThreeLowCharts.Replay0248
import Levine.RankThreeLowCharts.Replay0249
import Levine.RankThreeLowCharts.Replay0252
import Levine.RankThreeLowCharts.Replay0253
import Levine.RankThreeLowCharts.Replay0254
import Levine.RankThreeLowCharts.Replay0255
import Levine.RankThreeLowCharts.Replay0256
import Levine.RankThreeLowCharts.Replay0257
import Levine.RankThreeLowCharts.Replay0260
import Levine.RankThreeLowCharts.Replay0261
import Levine.RankThreeLowCharts.Replay0262
import Levine.RankThreeLowCharts.Replay0263

namespace Levine.RankThreeLowCharts

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem result248 : Row 248 :=
  of_replay 248 (by decide) row248 none (by kernel_check_true) tags248 replay248

private theorem result249 : Row 249 :=
  of_replay 249 (by decide) row249 (some index249) (by kernel_check_true) tags249 replay249

private theorem result252 : Row 252 :=
  of_replay 252 (by decide) row252 (some index252) (by kernel_check_true) tags252 replay252

private theorem result253 : Row 253 :=
  of_replay 253 (by decide) row253 (some index253) (by kernel_check_true) tags253 replay253

private theorem result254 : Row 254 :=
  of_replay 254 (by decide) row254 none (by kernel_check_true) tags254 replay254

private theorem result255 : Row 255 :=
  of_replay 255 (by decide) row255 (some index255) (by kernel_check_true) tags255 replay255

private theorem result256 : Row 256 :=
  of_replay 256 (by decide) row256 (some index256) (by kernel_check_true) tags256 replay256

private theorem result257 : Row 257 :=
  of_replay 257 (by decide) row257 none (by kernel_check_true) tags257 replay257

private theorem result260 : Row 260 :=
  of_replay 260 (by decide) row260 (some index260) (by kernel_check_true) tags260 replay260

private theorem result261 : Row 261 :=
  of_replay 261 (by decide) row261 (some index261) (by kernel_check_true) tags261 replay261

private theorem result262 : Row 262 :=
  of_replay 262 (by decide) row262 (some index262) (by kernel_check_true) tags262 replay262

private theorem result263 : Row 263 :=
  of_replay 263 (by decide) row263 (some index263) (by kernel_check_true) tags263 replay263

def keys14 : List ℕ := [248, 249, 252, 253, 254, 255, 256, 257, 260, 261, 262, 263]

theorem rows14 : Rows keys14 :=
  (cons result248 (cons result249 (cons result252 (cons result253 (cons result254 (cons result255 (cons result256 (cons result257 (cons result260 (cons result261 (cons result262 (cons result263 empty))))))))))))

end Levine.RankThreeLowCharts
