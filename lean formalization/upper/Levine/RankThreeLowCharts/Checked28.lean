import Levine.RankThreeLowCharts.Bridge
import Levine.RankThreeLowCharts.Replay0472
import Levine.RankThreeLowCharts.Replay0473
import Levine.RankThreeLowCharts.Replay0474
import Levine.RankThreeLowCharts.Replay0476
import Levine.RankThreeLowCharts.Replay0477
import Levine.RankThreeLowCharts.Replay0478
import Levine.RankThreeLowCharts.Replay0479
import Levine.RankThreeLowCharts.Replay0481
import Levine.RankThreeLowCharts.Replay0483
import Levine.RankThreeLowCharts.Replay0484
import Levine.RankThreeLowCharts.Replay0486
import Levine.RankThreeLowCharts.Replay0488

namespace Levine.RankThreeLowCharts

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem result472 : Row 472 :=
  of_replay 472 (by decide) row472 (some index472) (by kernel_check_true) tags472 replay472

private theorem result473 : Row 473 :=
  of_replay 473 (by decide) row473 (some index473) (by kernel_check_true) tags473 replay473

private theorem result474 : Row 474 :=
  of_replay 474 (by decide) row474 none (by kernel_check_true) tags474 replay474

private theorem result476 : Row 476 :=
  of_replay 476 (by decide) row476 (some index476) (by kernel_check_true) tags476 replay476

private theorem result477 : Row 477 :=
  of_replay 477 (by decide) row477 none (by kernel_check_true) tags477 replay477

private theorem result478 : Row 478 :=
  of_replay 478 (by decide) row478 (some index478) (by kernel_check_true) tags478 replay478

private theorem result479 : Row 479 :=
  of_replay 479 (by decide) row479 (some index479) (by kernel_check_true) tags479 replay479

private theorem result481 : Row 481 :=
  of_replay 481 (by decide) row481 (some index481) (by kernel_check_true) tags481 replay481

private theorem result483 : Row 483 :=
  of_replay 483 (by decide) row483 (some index483) (by kernel_check_true) tags483 replay483

private theorem result484 : Row 484 :=
  of_replay 484 (by decide) row484 (some index484) (by kernel_check_true) tags484 replay484

private theorem result486 : Row 486 :=
  of_replay 486 (by decide) row486 (some index486) (by kernel_check_true) tags486 replay486

private theorem result488 : Row 488 :=
  of_replay 488 (by decide) row488 (some index488) (by kernel_check_true) tags488 replay488

def keys28 : List ℕ := [472, 473, 474, 476, 477, 478, 479, 481, 483, 484, 486, 488]

theorem rows28 : Rows keys28 :=
  (cons result472 (cons result473 (cons result474 (cons result476 (cons result477 (cons result478 (cons result479 (cons result481 (cons result483 (cons result484 (cons result486 (cons result488 empty))))))))))))

end Levine.RankThreeLowCharts
