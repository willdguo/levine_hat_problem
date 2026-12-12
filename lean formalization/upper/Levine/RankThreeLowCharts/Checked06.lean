import Levine.RankThreeLowCharts.Bridge
import Levine.RankThreeLowCharts.Replay0085
import Levine.RankThreeLowCharts.Replay0086
import Levine.RankThreeLowCharts.Replay0088
import Levine.RankThreeLowCharts.Replay0089
import Levine.RankThreeLowCharts.Replay0090
import Levine.RankThreeLowCharts.Replay0092
import Levine.RankThreeLowCharts.Replay0093
import Levine.RankThreeLowCharts.Replay0094
import Levine.RankThreeLowCharts.Replay0095
import Levine.RankThreeLowCharts.Replay0096
import Levine.RankThreeLowCharts.Replay0097
import Levine.RankThreeLowCharts.Replay0098

namespace Levine.RankThreeLowCharts

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem result85 : Row 85 :=
  of_replay 85 (by decide) row85 (some index85) (by kernel_check_true) tags85 replay85

private theorem result86 : Row 86 :=
  of_replay 86 (by decide) row86 none (by kernel_check_true) tags86 replay86

private theorem result88 : Row 88 :=
  of_replay 88 (by decide) row88 (some index88) (by kernel_check_true) tags88 replay88

private theorem result89 : Row 89 :=
  of_replay 89 (by decide) row89 (some index89) (by kernel_check_true) tags89 replay89

private theorem result90 : Row 90 :=
  of_replay 90 (by decide) row90 (some index90) (by kernel_check_true) tags90 replay90

private theorem result92 : Row 92 :=
  of_replay 92 (by decide) row92 none (by kernel_check_true) tags92 replay92

private theorem result93 : Row 93 :=
  of_replay 93 (by decide) row93 none (by kernel_check_true) tags93 replay93

private theorem result94 : Row 94 :=
  of_replay 94 (by decide) row94 none (by kernel_check_true) tags94 replay94

private theorem result95 : Row 95 :=
  of_replay 95 (by decide) row95 (some index95) (by kernel_check_true) tags95 replay95

private theorem result96 : Row 96 :=
  of_replay 96 (by decide) row96 (some index96) (by kernel_check_true) tags96 replay96

private theorem result97 : Row 97 :=
  of_replay 97 (by decide) row97 (some index97) (by kernel_check_true) tags97 replay97

private theorem result98 : Row 98 :=
  of_replay 98 (by decide) row98 none (by kernel_check_true) tags98 replay98

def keys06 : List ℕ := [85, 86, 88, 89, 90, 92, 93, 94, 95, 96, 97, 98]

theorem rows06 : Rows keys06 :=
  (cons result85 (cons result86 (cons result88 (cons result89 (cons result90 (cons result92 (cons result93 (cons result94 (cons result95 (cons result96 (cons result97 (cons result98 empty))))))))))))

end Levine.RankThreeLowCharts
