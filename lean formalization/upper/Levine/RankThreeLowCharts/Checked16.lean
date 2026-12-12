import Levine.RankThreeLowCharts.Bridge
import Levine.RankThreeLowCharts.Replay0277
import Levine.RankThreeLowCharts.Replay0278
import Levine.RankThreeLowCharts.Replay0280
import Levine.RankThreeLowCharts.Replay0284
import Levine.RankThreeLowCharts.Replay0285
import Levine.RankThreeLowCharts.Replay0286
import Levine.RankThreeLowCharts.Replay0287
import Levine.RankThreeLowCharts.Replay0288
import Levine.RankThreeLowCharts.Replay0289
import Levine.RankThreeLowCharts.Replay0290
import Levine.RankThreeLowCharts.Replay0291
import Levine.RankThreeLowCharts.Replay0293

namespace Levine.RankThreeLowCharts

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem result277 : Row 277 :=
  of_replay 277 (by decide) row277 (some index277) (by kernel_check_true) tags277 replay277

private theorem result278 : Row 278 :=
  of_replay 278 (by decide) row278 (some index278) (by kernel_check_true) tags278 replay278

private theorem result280 : Row 280 :=
  of_replay 280 (by decide) row280 none (by kernel_check_true) tags280 replay280

private theorem result284 : Row 284 :=
  of_replay 284 (by decide) row284 (some index284) (by kernel_check_true) tags284 replay284

private theorem result285 : Row 285 :=
  of_replay 285 (by decide) row285 (some index285) (by kernel_check_true) tags285 replay285

private theorem result286 : Row 286 :=
  of_replay 286 (by decide) row286 (some index286) (by kernel_check_true) tags286 replay286

private theorem result287 : Row 287 :=
  of_replay 287 (by decide) row287 (some index287) (by kernel_check_true) tags287 replay287

private theorem result288 : Row 288 :=
  of_replay 288 (by decide) row288 none (by kernel_check_true) tags288 replay288

private theorem result289 : Row 289 :=
  of_replay 289 (by decide) row289 none (by kernel_check_true) tags289 replay289

private theorem result290 : Row 290 :=
  of_replay 290 (by decide) row290 (some index290) (by kernel_check_true) tags290 replay290

private theorem result291 : Row 291 :=
  of_replay 291 (by decide) row291 none (by kernel_check_true) tags291 replay291

private theorem result293 : Row 293 :=
  of_replay 293 (by decide) row293 none (by kernel_check_true) tags293 replay293

def keys16 : List ℕ := [277, 278, 280, 284, 285, 286, 287, 288, 289, 290, 291, 293]

theorem rows16 : Rows keys16 :=
  (cons result277 (cons result278 (cons result280 (cons result284 (cons result285 (cons result286 (cons result287 (cons result288 (cons result289 (cons result290 (cons result291 (cons result293 empty))))))))))))

end Levine.RankThreeLowCharts
