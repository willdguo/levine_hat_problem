import Levine.RankThreeLowCharts.Bridge
import Levine.RankThreeLowCharts.Replay0125
import Levine.RankThreeLowCharts.Replay0126
import Levine.RankThreeLowCharts.Replay0128
import Levine.RankThreeLowCharts.Replay0129
import Levine.RankThreeLowCharts.Replay0130
import Levine.RankThreeLowCharts.Replay0132
import Levine.RankThreeLowCharts.Replay0134
import Levine.RankThreeLowCharts.Replay0136
import Levine.RankThreeLowCharts.Replay0137
import Levine.RankThreeLowCharts.Replay0138
import Levine.RankThreeLowCharts.Replay0140
import Levine.RankThreeLowCharts.Replay0141

namespace Levine.RankThreeLowCharts

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem result125 : Row 125 :=
  of_replay 125 (by decide) row125 none (by kernel_check_true) tags125 replay125

private theorem result126 : Row 126 :=
  of_replay 126 (by decide) row126 none (by kernel_check_true) tags126 replay126

private theorem result128 : Row 128 :=
  of_replay 128 (by decide) row128 none (by kernel_check_true) tags128 replay128

private theorem result129 : Row 129 :=
  of_replay 129 (by decide) row129 none (by kernel_check_true) tags129 replay129

private theorem result130 : Row 130 :=
  of_replay 130 (by decide) row130 (some index130) (by kernel_check_true) tags130 replay130

private theorem result132 : Row 132 :=
  of_replay 132 (by decide) row132 none (by kernel_check_true) tags132 replay132

private theorem result134 : Row 134 :=
  of_replay 134 (by decide) row134 none (by kernel_check_true) tags134 replay134

private theorem result136 : Row 136 :=
  of_replay 136 (by decide) row136 (some index136) (by kernel_check_true) tags136 replay136

private theorem result137 : Row 137 :=
  of_replay 137 (by decide) row137 (some index137) (by kernel_check_true) tags137 replay137

private theorem result138 : Row 138 :=
  of_replay 138 (by decide) row138 (some index138) (by kernel_check_true) tags138 replay138

private theorem result140 : Row 140 :=
  of_replay 140 (by decide) row140 (some index140) (by kernel_check_true) tags140 replay140

private theorem result141 : Row 141 :=
  of_replay 141 (by decide) row141 (some index141) (by kernel_check_true) tags141 replay141

def keys09 : List ℕ := [125, 126, 128, 129, 130, 132, 134, 136, 137, 138, 140, 141]

theorem rows09 : Rows keys09 :=
  (cons result125 (cons result126 (cons result128 (cons result129 (cons result130 (cons result132 (cons result134 (cons result136 (cons result137 (cons result138 (cons result140 (cons result141 empty))))))))))))

end Levine.RankThreeLowCharts
