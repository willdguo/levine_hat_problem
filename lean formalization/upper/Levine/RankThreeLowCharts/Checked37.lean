import Levine.RankThreeLowCharts.Bridge
import Levine.RankThreeLowCharts.Replay0649
import Levine.RankThreeLowCharts.Replay0650
import Levine.RankThreeLowCharts.Replay0655
import Levine.RankThreeLowCharts.Replay0657
import Levine.RankThreeLowCharts.Replay0664
import Levine.RankThreeLowCharts.Replay0666
import Levine.RankThreeLowCharts.Replay0667
import Levine.RankThreeLowCharts.Replay0668
import Levine.RankThreeLowCharts.Replay0669
import Levine.RankThreeLowCharts.Replay0672
import Levine.RankThreeLowCharts.Replay0676
import Levine.RankThreeLowCharts.Replay0681

namespace Levine.RankThreeLowCharts

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem result649 : Row 649 :=
  of_replay 649 (by decide) row649 (some index649) (by kernel_check_true) tags649 replay649

private theorem result650 : Row 650 :=
  of_replay 650 (by decide) row650 none (by kernel_check_true) tags650 replay650

private theorem result655 : Row 655 :=
  of_replay 655 (by decide) row655 (some index655) (by kernel_check_true) tags655 replay655

private theorem result657 : Row 657 :=
  of_replay 657 (by decide) row657 (some index657) (by kernel_check_true) tags657 replay657

private theorem result664 : Row 664 :=
  of_replay 664 (by decide) row664 (some index664) (by kernel_check_true) tags664 replay664

private theorem result666 : Row 666 :=
  of_replay 666 (by decide) row666 (some index666) (by kernel_check_true) tags666 replay666

private theorem result667 : Row 667 :=
  of_replay 667 (by decide) row667 (some index667) (by kernel_check_true) tags667 replay667

private theorem result668 : Row 668 :=
  of_replay 668 (by decide) row668 none (by kernel_check_true) tags668 replay668

private theorem result669 : Row 669 :=
  of_replay 669 (by decide) row669 (some index669) (by kernel_check_true) tags669 replay669

private theorem result672 : Row 672 :=
  of_replay 672 (by decide) row672 (some index672) (by kernel_check_true) tags672 replay672

private theorem result676 : Row 676 :=
  of_replay 676 (by decide) row676 (some index676) (by kernel_check_true) tags676 replay676

private theorem result681 : Row 681 :=
  of_replay 681 (by decide) row681 (some index681) (by kernel_check_true) tags681 replay681

def keys37 : List ℕ := [649, 650, 655, 657, 664, 666, 667, 668, 669, 672, 676, 681]

theorem rows37 : Rows keys37 :=
  (cons result649 (cons result650 (cons result655 (cons result657 (cons result664 (cons result666 (cons result667 (cons result668 (cons result669 (cons result672 (cons result676 (cons result681 empty))))))))))))

end Levine.RankThreeLowCharts
