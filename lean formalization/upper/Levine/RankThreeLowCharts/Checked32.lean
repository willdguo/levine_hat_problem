import Levine.RankThreeLowCharts.Bridge
import Levine.RankThreeLowCharts.Replay0536
import Levine.RankThreeLowCharts.Replay0539
import Levine.RankThreeLowCharts.Replay0541
import Levine.RankThreeLowCharts.Replay0546
import Levine.RankThreeLowCharts.Replay0547
import Levine.RankThreeLowCharts.Replay0550
import Levine.RankThreeLowCharts.Replay0551
import Levine.RankThreeLowCharts.Replay0552
import Levine.RankThreeLowCharts.Replay0557
import Levine.RankThreeLowCharts.Replay0558
import Levine.RankThreeLowCharts.Replay0560
import Levine.RankThreeLowCharts.Replay0561

namespace Levine.RankThreeLowCharts

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem result536 : Row 536 :=
  of_replay 536 (by decide) row536 none (by kernel_check_true) tags536 replay536

private theorem result539 : Row 539 :=
  of_replay 539 (by decide) row539 (some index539) (by kernel_check_true) tags539 replay539

private theorem result541 : Row 541 :=
  of_replay 541 (by decide) row541 (some index541) (by kernel_check_true) tags541 replay541

private theorem result546 : Row 546 :=
  of_replay 546 (by decide) row546 (some index546) (by kernel_check_true) tags546 replay546

private theorem result547 : Row 547 :=
  of_replay 547 (by decide) row547 none (by kernel_check_true) tags547 replay547

private theorem result550 : Row 550 :=
  of_replay 550 (by decide) row550 (some index550) (by kernel_check_true) tags550 replay550

private theorem result551 : Row 551 :=
  of_replay 551 (by decide) row551 (some index551) (by kernel_check_true) tags551 replay551

private theorem result552 : Row 552 :=
  of_replay 552 (by decide) row552 (some index552) (by kernel_check_true) tags552 replay552

private theorem result557 : Row 557 :=
  of_replay 557 (by decide) row557 (some index557) (by kernel_check_true) tags557 replay557

private theorem result558 : Row 558 :=
  of_replay 558 (by decide) row558 (some index558) (by kernel_check_true) tags558 replay558

private theorem result560 : Row 560 :=
  of_replay 560 (by decide) row560 (some index560) (by kernel_check_true) tags560 replay560

private theorem result561 : Row 561 :=
  of_replay 561 (by decide) row561 (some index561) (by kernel_check_true) tags561 replay561

def keys32 : List ℕ := [536, 539, 541, 546, 547, 550, 551, 552, 557, 558, 560, 561]

theorem rows32 : Rows keys32 :=
  (cons result536 (cons result539 (cons result541 (cons result546 (cons result547 (cons result550 (cons result551 (cons result552 (cons result557 (cons result558 (cons result560 (cons result561 empty))))))))))))

end Levine.RankThreeLowCharts
