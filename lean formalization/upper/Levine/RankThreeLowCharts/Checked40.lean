import Levine.RankThreeLowCharts.Bridge
import Levine.RankThreeLowCharts.Replay0793
import Levine.RankThreeLowCharts.Replay0794
import Levine.RankThreeLowCharts.Replay0795
import Levine.RankThreeLowCharts.Replay0796
import Levine.RankThreeLowCharts.Replay0798
import Levine.RankThreeLowCharts.Replay0803
import Levine.RankThreeLowCharts.Replay0804
import Levine.RankThreeLowCharts.Replay0807
import Levine.RankThreeLowCharts.Replay0808
import Levine.RankThreeLowCharts.Replay0811
import Levine.RankThreeLowCharts.Replay0815
import Levine.RankThreeLowCharts.Replay0816

namespace Levine.RankThreeLowCharts

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem result793 : Row 793 :=
  of_replay 793 (by decide) row793 none (by kernel_check_true) tags793 replay793

private theorem result794 : Row 794 :=
  of_replay 794 (by decide) row794 none (by kernel_check_true) tags794 replay794

private theorem result795 : Row 795 :=
  of_replay 795 (by decide) row795 (some index795) (by kernel_check_true) tags795 replay795

private theorem result796 : Row 796 :=
  of_replay 796 (by decide) row796 (some index796) (by kernel_check_true) tags796 replay796

private theorem result798 : Row 798 :=
  of_replay 798 (by decide) row798 none (by kernel_check_true) tags798 replay798

private theorem result803 : Row 803 :=
  of_replay 803 (by decide) row803 none (by kernel_check_true) tags803 replay803

private theorem result804 : Row 804 :=
  of_replay 804 (by decide) row804 none (by kernel_check_true) tags804 replay804

private theorem result807 : Row 807 :=
  of_replay 807 (by decide) row807 (some index807) (by kernel_check_true) tags807 replay807

private theorem result808 : Row 808 :=
  of_replay 808 (by decide) row808 (some index808) (by kernel_check_true) tags808 replay808

private theorem result811 : Row 811 :=
  of_replay 811 (by decide) row811 (some index811) (by kernel_check_true) tags811 replay811

private theorem result815 : Row 815 :=
  of_replay 815 (by decide) row815 (some index815) (by kernel_check_true) tags815 replay815

private theorem result816 : Row 816 :=
  of_replay 816 (by decide) row816 (some index816) (by kernel_check_true) tags816 replay816

def keys40 : List ℕ := [793, 794, 795, 796, 798, 803, 804, 807, 808, 811, 815, 816]

theorem rows40 : Rows keys40 :=
  (cons result793 (cons result794 (cons result795 (cons result796 (cons result798 (cons result803 (cons result804 (cons result807 (cons result808 (cons result811 (cons result815 (cons result816 empty))))))))))))

end Levine.RankThreeLowCharts
