import Levine.RankThreeLowCharts.Bridge
import Levine.RankThreeLowCharts.Replay0607
import Levine.RankThreeLowCharts.Replay0608
import Levine.RankThreeLowCharts.Replay0609
import Levine.RankThreeLowCharts.Replay0613
import Levine.RankThreeLowCharts.Replay0614
import Levine.RankThreeLowCharts.Replay0622
import Levine.RankThreeLowCharts.Replay0624
import Levine.RankThreeLowCharts.Replay0625
import Levine.RankThreeLowCharts.Replay0627
import Levine.RankThreeLowCharts.Replay0628
import Levine.RankThreeLowCharts.Replay0630
import Levine.RankThreeLowCharts.Replay0631

namespace Levine.RankThreeLowCharts

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem result607 : Row 607 :=
  of_replay 607 (by decide) row607 none (by kernel_check_true) tags607 replay607

private theorem result608 : Row 608 :=
  of_replay 608 (by decide) row608 none (by kernel_check_true) tags608 replay608

private theorem result609 : Row 609 :=
  of_replay 609 (by decide) row609 (some index609) (by kernel_check_true) tags609 replay609

private theorem result613 : Row 613 :=
  of_replay 613 (by decide) row613 (some index613) (by kernel_check_true) tags613 replay613

private theorem result614 : Row 614 :=
  of_replay 614 (by decide) row614 none (by kernel_check_true) tags614 replay614

private theorem result622 : Row 622 :=
  of_replay 622 (by decide) row622 (some index622) (by kernel_check_true) tags622 replay622

private theorem result624 : Row 624 :=
  of_replay 624 (by decide) row624 (some index624) (by kernel_check_true) tags624 replay624

private theorem result625 : Row 625 :=
  of_replay 625 (by decide) row625 (some index625) (by kernel_check_true) tags625 replay625

private theorem result627 : Row 627 :=
  of_replay 627 (by decide) row627 (some index627) (by kernel_check_true) tags627 replay627

private theorem result628 : Row 628 :=
  of_replay 628 (by decide) row628 none (by kernel_check_true) tags628 replay628

private theorem result630 : Row 630 :=
  of_replay 630 (by decide) row630 (some index630) (by kernel_check_true) tags630 replay630

private theorem result631 : Row 631 :=
  of_replay 631 (by decide) row631 (some index631) (by kernel_check_true) tags631 replay631

def keys35 : List ℕ := [607, 608, 609, 613, 614, 622, 624, 625, 627, 628, 630, 631]

theorem rows35 : Rows keys35 :=
  (cons result607 (cons result608 (cons result609 (cons result613 (cons result614 (cons result622 (cons result624 (cons result625 (cons result627 (cons result628 (cons result630 (cons result631 empty))))))))))))

end Levine.RankThreeLowCharts
