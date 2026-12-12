import Levine.RankThreeLowCharts.Bridge
import Levine.RankThreeLowCharts.Replay0380
import Levine.RankThreeLowCharts.Replay0381
import Levine.RankThreeLowCharts.Replay0382
import Levine.RankThreeLowCharts.Replay0383
import Levine.RankThreeLowCharts.Replay0384
import Levine.RankThreeLowCharts.Replay0387
import Levine.RankThreeLowCharts.Replay0388
import Levine.RankThreeLowCharts.Replay0389
import Levine.RankThreeLowCharts.Replay0390
import Levine.RankThreeLowCharts.Replay0391
import Levine.RankThreeLowCharts.Replay0394
import Levine.RankThreeLowCharts.Replay0395

namespace Levine.RankThreeLowCharts

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem result380 : Row 380 :=
  of_replay 380 (by decide) row380 none (by kernel_check_true) tags380 replay380

private theorem result381 : Row 381 :=
  of_replay 381 (by decide) row381 none (by kernel_check_true) tags381 replay381

private theorem result382 : Row 382 :=
  of_replay 382 (by decide) row382 none (by kernel_check_true) tags382 replay382

private theorem result383 : Row 383 :=
  of_replay 383 (by decide) row383 none (by kernel_check_true) tags383 replay383

private theorem result384 : Row 384 :=
  of_replay 384 (by decide) row384 none (by kernel_check_true) tags384 replay384

private theorem result387 : Row 387 :=
  of_replay 387 (by decide) row387 none (by kernel_check_true) tags387 replay387

private theorem result388 : Row 388 :=
  of_replay 388 (by decide) row388 none (by kernel_check_true) tags388 replay388

private theorem result389 : Row 389 :=
  of_replay 389 (by decide) row389 none (by kernel_check_true) tags389 replay389

private theorem result390 : Row 390 :=
  of_replay 390 (by decide) row390 none (by kernel_check_true) tags390 replay390

private theorem result391 : Row 391 :=
  of_replay 391 (by decide) row391 (some index391) (by kernel_check_true) tags391 replay391

private theorem result394 : Row 394 :=
  of_replay 394 (by decide) row394 (some index394) (by kernel_check_true) tags394 replay394

private theorem result395 : Row 395 :=
  of_replay 395 (by decide) row395 (some index395) (by kernel_check_true) tags395 replay395

def keys23 : List ℕ := [380, 381, 382, 383, 384, 387, 388, 389, 390, 391, 394, 395]

theorem rows23 : Rows keys23 :=
  (cons result380 (cons result381 (cons result382 (cons result383 (cons result384 (cons result387 (cons result388 (cons result389 (cons result390 (cons result391 (cons result394 (cons result395 empty))))))))))))

end Levine.RankThreeLowCharts
