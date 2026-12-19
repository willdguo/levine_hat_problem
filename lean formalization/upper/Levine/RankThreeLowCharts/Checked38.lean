import Levine.RankThreeLowCharts.Insert
import Levine.RankThreeLowCharts.Replay0689
import Levine.RankThreeLowCharts.Replay0695
import Levine.RankThreeLowCharts.Replay0696
import Levine.RankThreeLowCharts.Replay0697
import Levine.RankThreeLowCharts.Replay0701
import Levine.RankThreeLowCharts.Replay0704
import Levine.RankThreeLowCharts.Replay0706
import Levine.RankThreeLowCharts.Replay0707
import Levine.RankThreeLowCharts.Replay0711
import Levine.RankThreeLowCharts.Replay0720
import Levine.RankThreeLowCharts.Replay0721
import Levine.RankThreeLowCharts.Replay0729

namespace Levine.RankThreeLowCharts

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem result689 : Row 689 :=
  of_replay 689 (by decide) row689 none (by kernel_check_true) tags689 replay689

private theorem result695 : Row 695 :=
  of_insert 695 (by decide) row695 index695 (by kernel_check_true) tags695 replay695

private theorem result696 : Row 696 :=
  of_replay 696 (by decide) row696 none (by kernel_check_true) tags696 replay696

private theorem result697 : Row 697 :=
  of_insert 697 (by decide) row697 index697 (by kernel_check_true) tags697 replay697

private theorem result701 : Row 701 :=
  of_insert 701 (by decide) row701 index701 (by kernel_check_true) tags701 replay701

private theorem result704 : Row 704 :=
  of_insert 704 (by decide) row704 index704 (by kernel_check_true) tags704 replay704

private theorem result706 : Row 706 :=
  of_insert 706 (by decide) row706 index706 (by kernel_check_true) tags706 replay706

private theorem result707 : Row 707 :=
  of_insert 707 (by decide) row707 index707 (by kernel_check_true) tags707 replay707

private theorem result711 : Row 711 :=
  of_insert 711 (by decide) row711 index711 (by kernel_check_true) tags711 replay711

private theorem result720 : Row 720 :=
  of_insert 720 (by decide) row720 index720 (by kernel_check_true) tags720 replay720

private theorem result721 : Row 721 :=
  of_insert 721 (by decide) row721 index721 (by kernel_check_true) tags721 replay721

private theorem result729 : Row 729 :=
  of_insert 729 (by decide) row729 index729 (by kernel_check_true) tags729 replay729

def keys38 : List ℕ := [689, 695, 696, 697, 701, 704, 706, 707, 711, 720, 721, 729]

theorem rows38 : Rows keys38 :=
  (cons result689 (cons result695 (cons result696 (cons result697 (cons result701 (cons result704 (cons result706 (cons result707 (cons result711 (cons result720 (cons result721 (cons result729 empty))))))))))))

end Levine.RankThreeLowCharts
