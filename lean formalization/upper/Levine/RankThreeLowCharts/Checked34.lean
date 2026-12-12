import Levine.RankThreeLowCharts.Bridge
import Levine.RankThreeLowCharts.Replay0579
import Levine.RankThreeLowCharts.Replay0580
import Levine.RankThreeLowCharts.Replay0584
import Levine.RankThreeLowCharts.Replay0585
import Levine.RankThreeLowCharts.Replay0586
import Levine.RankThreeLowCharts.Replay0588
import Levine.RankThreeLowCharts.Replay0592
import Levine.RankThreeLowCharts.Replay0593
import Levine.RankThreeLowCharts.Replay0594
import Levine.RankThreeLowCharts.Replay0595
import Levine.RankThreeLowCharts.Replay0604
import Levine.RankThreeLowCharts.Replay0605

namespace Levine.RankThreeLowCharts

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem result579 : Row 579 :=
  of_replay 579 (by decide) row579 (some index579) (by kernel_check_true) tags579 replay579

private theorem result580 : Row 580 :=
  of_replay 580 (by decide) row580 (some index580) (by kernel_check_true) tags580 replay580

private theorem result584 : Row 584 :=
  of_replay 584 (by decide) row584 none (by kernel_check_true) tags584 replay584

private theorem result585 : Row 585 :=
  of_replay 585 (by decide) row585 none (by kernel_check_true) tags585 replay585

private theorem result586 : Row 586 :=
  of_replay 586 (by decide) row586 none (by kernel_check_true) tags586 replay586

private theorem result588 : Row 588 :=
  of_replay 588 (by decide) row588 (some index588) (by kernel_check_true) tags588 replay588

private theorem result592 : Row 592 :=
  of_replay 592 (by decide) row592 (some index592) (by kernel_check_true) tags592 replay592

private theorem result593 : Row 593 :=
  of_replay 593 (by decide) row593 (some index593) (by kernel_check_true) tags593 replay593

private theorem result594 : Row 594 :=
  of_replay 594 (by decide) row594 none (by kernel_check_true) tags594 replay594

private theorem result595 : Row 595 :=
  of_replay 595 (by decide) row595 none (by kernel_check_true) tags595 replay595

private theorem result604 : Row 604 :=
  of_replay 604 (by decide) row604 none (by kernel_check_true) tags604 replay604

private theorem result605 : Row 605 :=
  of_replay 605 (by decide) row605 none (by kernel_check_true) tags605 replay605

def keys34 : List ℕ := [579, 580, 584, 585, 586, 588, 592, 593, 594, 595, 604, 605]

theorem rows34 : Rows keys34 :=
  (cons result579 (cons result580 (cons result584 (cons result585 (cons result586 (cons result588 (cons result592 (cons result593 (cons result594 (cons result595 (cons result604 (cons result605 empty))))))))))))

end Levine.RankThreeLowCharts
