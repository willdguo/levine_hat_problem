import Levine.RankThreeLowCharts.Bridge
import Levine.RankThreeLowCharts.Replay0633
import Levine.RankThreeLowCharts.Replay0634
import Levine.RankThreeLowCharts.Replay0635
import Levine.RankThreeLowCharts.Replay0637
import Levine.RankThreeLowCharts.Replay0638
import Levine.RankThreeLowCharts.Replay0641
import Levine.RankThreeLowCharts.Replay0642
import Levine.RankThreeLowCharts.Replay0644
import Levine.RankThreeLowCharts.Replay0645
import Levine.RankThreeLowCharts.Replay0646
import Levine.RankThreeLowCharts.Replay0647
import Levine.RankThreeLowCharts.Replay0648

namespace Levine.RankThreeLowCharts

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem result633 : Row 633 :=
  of_replay 633 (by decide) row633 (some index633) (by kernel_check_true) tags633 replay633

private theorem result634 : Row 634 :=
  of_replay 634 (by decide) row634 (some index634) (by kernel_check_true) tags634 replay634

private theorem result635 : Row 635 :=
  of_replay 635 (by decide) row635 none (by kernel_check_true) tags635 replay635

private theorem result637 : Row 637 :=
  of_replay 637 (by decide) row637 (some index637) (by kernel_check_true) tags637 replay637

private theorem result638 : Row 638 :=
  of_replay 638 (by decide) row638 none (by kernel_check_true) tags638 replay638

private theorem result641 : Row 641 :=
  of_replay 641 (by decide) row641 (some index641) (by kernel_check_true) tags641 replay641

private theorem result642 : Row 642 :=
  of_replay 642 (by decide) row642 (some index642) (by kernel_check_true) tags642 replay642

private theorem result644 : Row 644 :=
  of_replay 644 (by decide) row644 none (by kernel_check_true) tags644 replay644

private theorem result645 : Row 645 :=
  of_replay 645 (by decide) row645 (some index645) (by kernel_check_true) tags645 replay645

private theorem result646 : Row 646 :=
  of_replay 646 (by decide) row646 none (by kernel_check_true) tags646 replay646

private theorem result647 : Row 647 :=
  of_replay 647 (by decide) row647 (some index647) (by kernel_check_true) tags647 replay647

private theorem result648 : Row 648 :=
  of_replay 648 (by decide) row648 (some index648) (by kernel_check_true) tags648 replay648

def keys36 : List ℕ := [633, 634, 635, 637, 638, 641, 642, 644, 645, 646, 647, 648]

theorem rows36 : Rows keys36 :=
  (cons result633 (cons result634 (cons result635 (cons result637 (cons result638 (cons result641 (cons result642 (cons result644 (cons result645 (cons result646 (cons result647 (cons result648 empty))))))))))))

end Levine.RankThreeLowCharts
