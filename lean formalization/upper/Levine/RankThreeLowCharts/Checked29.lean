import Levine.RankThreeLowCharts.Bridge
import Levine.RankThreeLowCharts.Replay0491
import Levine.RankThreeLowCharts.Replay0492
import Levine.RankThreeLowCharts.Replay0493
import Levine.RankThreeLowCharts.Replay0494
import Levine.RankThreeLowCharts.Replay0495
import Levine.RankThreeLowCharts.Replay0496
import Levine.RankThreeLowCharts.Replay0499
import Levine.RankThreeLowCharts.Replay0500
import Levine.RankThreeLowCharts.Replay0502
import Levine.RankThreeLowCharts.Replay0504
import Levine.RankThreeLowCharts.Replay0505
import Levine.RankThreeLowCharts.Replay0507

namespace Levine.RankThreeLowCharts

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem result491 : Row 491 :=
  of_replay 491 (by decide) row491 none (by kernel_check_true) tags491 replay491

private theorem result492 : Row 492 :=
  of_replay 492 (by decide) row492 (some index492) (by kernel_check_true) tags492 replay492

private theorem result493 : Row 493 :=
  of_replay 493 (by decide) row493 (some index493) (by kernel_check_true) tags493 replay493

private theorem result494 : Row 494 :=
  of_replay 494 (by decide) row494 (some index494) (by kernel_check_true) tags494 replay494

private theorem result495 : Row 495 :=
  of_replay 495 (by decide) row495 (some index495) (by kernel_check_true) tags495 replay495

private theorem result496 : Row 496 :=
  of_replay 496 (by decide) row496 (some index496) (by kernel_check_true) tags496 replay496

private theorem result499 : Row 499 :=
  of_replay 499 (by decide) row499 (some index499) (by kernel_check_true) tags499 replay499

private theorem result500 : Row 500 :=
  of_replay 500 (by decide) row500 (some index500) (by kernel_check_true) tags500 replay500

private theorem result502 : Row 502 :=
  of_replay 502 (by decide) row502 (some index502) (by kernel_check_true) tags502 replay502

private theorem result504 : Row 504 :=
  of_replay 504 (by decide) row504 (some index504) (by kernel_check_true) tags504 replay504

private theorem result505 : Row 505 :=
  of_replay 505 (by decide) row505 none (by kernel_check_true) tags505 replay505

private theorem result507 : Row 507 :=
  of_replay 507 (by decide) row507 (some index507) (by kernel_check_true) tags507 replay507

def keys29 : List ℕ := [491, 492, 493, 494, 495, 496, 499, 500, 502, 504, 505, 507]

theorem rows29 : Rows keys29 :=
  (cons result491 (cons result492 (cons result493 (cons result494 (cons result495 (cons result496 (cons result499 (cons result500 (cons result502 (cons result504 (cons result505 (cons result507 empty))))))))))))

end Levine.RankThreeLowCharts
