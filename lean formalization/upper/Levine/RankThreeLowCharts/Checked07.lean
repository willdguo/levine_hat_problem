import Levine.RankThreeLowCharts.Bridge
import Levine.RankThreeLowCharts.Replay0099
import Levine.RankThreeLowCharts.Replay0100
import Levine.RankThreeLowCharts.Replay0101
import Levine.RankThreeLowCharts.Replay0102
import Levine.RankThreeLowCharts.Replay0103
import Levine.RankThreeLowCharts.Replay0104
import Levine.RankThreeLowCharts.Replay0105
import Levine.RankThreeLowCharts.Replay0107
import Levine.RankThreeLowCharts.Replay0108
import Levine.RankThreeLowCharts.Replay0109
import Levine.RankThreeLowCharts.Replay0110
import Levine.RankThreeLowCharts.Replay0111

namespace Levine.RankThreeLowCharts

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem result99 : Row 99 :=
  of_replay 99 (by decide) row99 (some index99) (by kernel_check_true) tags99 replay99

private theorem result100 : Row 100 :=
  of_replay 100 (by decide) row100 (some index100) (by kernel_check_true) tags100 replay100

private theorem result101 : Row 101 :=
  of_replay 101 (by decide) row101 none (by kernel_check_true) tags101 replay101

private theorem result102 : Row 102 :=
  of_replay 102 (by decide) row102 none (by kernel_check_true) tags102 replay102

private theorem result103 : Row 103 :=
  of_replay 103 (by decide) row103 (some index103) (by kernel_check_true) tags103 replay103

private theorem result104 : Row 104 :=
  of_replay 104 (by decide) row104 none (by kernel_check_true) tags104 replay104

private theorem result105 : Row 105 :=
  of_replay 105 (by decide) row105 none (by kernel_check_true) tags105 replay105

private theorem result107 : Row 107 :=
  of_replay 107 (by decide) row107 none (by kernel_check_true) tags107 replay107

private theorem result108 : Row 108 :=
  of_replay 108 (by decide) row108 none (by kernel_check_true) tags108 replay108

private theorem result109 : Row 109 :=
  of_replay 109 (by decide) row109 none (by kernel_check_true) tags109 replay109

private theorem result110 : Row 110 :=
  of_replay 110 (by decide) row110 none (by kernel_check_true) tags110 replay110

private theorem result111 : Row 111 :=
  of_replay 111 (by decide) row111 none (by kernel_check_true) tags111 replay111

def keys07 : List ℕ := [99, 100, 101, 102, 103, 104, 105, 107, 108, 109, 110, 111]

theorem rows07 : Rows keys07 :=
  (cons result99 (cons result100 (cons result101 (cons result102 (cons result103 (cons result104 (cons result105 (cons result107 (cons result108 (cons result109 (cons result110 (cons result111 empty))))))))))))

end Levine.RankThreeLowCharts
