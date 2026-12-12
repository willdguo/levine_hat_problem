import Levine.RankThreeLowCharts.Bridge
import Levine.RankThreeLowCharts.Replay0142
import Levine.RankThreeLowCharts.Replay0143
import Levine.RankThreeLowCharts.Replay0148
import Levine.RankThreeLowCharts.Replay0151
import Levine.RankThreeLowCharts.Replay0152
import Levine.RankThreeLowCharts.Replay0153
import Levine.RankThreeLowCharts.Replay0154
import Levine.RankThreeLowCharts.Replay0155
import Levine.RankThreeLowCharts.Replay0156
import Levine.RankThreeLowCharts.Replay0158
import Levine.RankThreeLowCharts.Replay0159
import Levine.RankThreeLowCharts.Replay0160

namespace Levine.RankThreeLowCharts

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem result142 : Row 142 :=
  of_replay 142 (by decide) row142 none (by kernel_check_true) tags142 replay142

private theorem result143 : Row 143 :=
  of_replay 143 (by decide) row143 (some index143) (by kernel_check_true) tags143 replay143

private theorem result148 : Row 148 :=
  of_replay 148 (by decide) row148 none (by kernel_check_true) tags148 replay148

private theorem result151 : Row 151 :=
  of_replay 151 (by decide) row151 none (by kernel_check_true) tags151 replay151

private theorem result152 : Row 152 :=
  of_replay 152 (by decide) row152 none (by kernel_check_true) tags152 replay152

private theorem result153 : Row 153 :=
  of_replay 153 (by decide) row153 none (by kernel_check_true) tags153 replay153

private theorem result154 : Row 154 :=
  of_replay 154 (by decide) row154 none (by kernel_check_true) tags154 replay154

private theorem result155 : Row 155 :=
  of_replay 155 (by decide) row155 (some index155) (by kernel_check_true) tags155 replay155

private theorem result156 : Row 156 :=
  of_replay 156 (by decide) row156 (some index156) (by kernel_check_true) tags156 replay156

private theorem result158 : Row 158 :=
  of_replay 158 (by decide) row158 (some index158) (by kernel_check_true) tags158 replay158

private theorem result159 : Row 159 :=
  of_replay 159 (by decide) row159 (some index159) (by kernel_check_true) tags159 replay159

private theorem result160 : Row 160 :=
  of_replay 160 (by decide) row160 (some index160) (by kernel_check_true) tags160 replay160

def keys10 : List ℕ := [142, 143, 148, 151, 152, 153, 154, 155, 156, 158, 159, 160]

theorem rows10 : Rows keys10 :=
  (cons result142 (cons result143 (cons result148 (cons result151 (cons result152 (cons result153 (cons result154 (cons result155 (cons result156 (cons result158 (cons result159 (cons result160 empty))))))))))))

end Levine.RankThreeLowCharts
