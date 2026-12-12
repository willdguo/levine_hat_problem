import Levine.RankThreeLowCharts.Bridge
import Levine.RankThreeLowCharts.Replay0072
import Levine.RankThreeLowCharts.Replay0073
import Levine.RankThreeLowCharts.Replay0074
import Levine.RankThreeLowCharts.Replay0075
import Levine.RankThreeLowCharts.Replay0076
import Levine.RankThreeLowCharts.Replay0077
import Levine.RankThreeLowCharts.Replay0078
import Levine.RankThreeLowCharts.Replay0079
import Levine.RankThreeLowCharts.Replay0080
import Levine.RankThreeLowCharts.Replay0081
import Levine.RankThreeLowCharts.Replay0083
import Levine.RankThreeLowCharts.Replay0084

namespace Levine.RankThreeLowCharts

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem result72 : Row 72 :=
  of_replay 72 (by decide) row72 (some index72) (by kernel_check_true) tags72 replay72

private theorem result73 : Row 73 :=
  of_replay 73 (by decide) row73 (some index73) (by kernel_check_true) tags73 replay73

private theorem result74 : Row 74 :=
  of_replay 74 (by decide) row74 none (by kernel_check_true) tags74 replay74

private theorem result75 : Row 75 :=
  of_replay 75 (by decide) row75 (some index75) (by kernel_check_true) tags75 replay75

private theorem result76 : Row 76 :=
  of_replay 76 (by decide) row76 none (by kernel_check_true) tags76 replay76

private theorem result77 : Row 77 :=
  of_replay 77 (by decide) row77 (some index77) (by kernel_check_true) tags77 replay77

private theorem result78 : Row 78 :=
  of_replay 78 (by decide) row78 (some index78) (by kernel_check_true) tags78 replay78

private theorem result79 : Row 79 :=
  of_replay 79 (by decide) row79 (some index79) (by kernel_check_true) tags79 replay79

private theorem result80 : Row 80 :=
  of_replay 80 (by decide) row80 (some index80) (by kernel_check_true) tags80 replay80

private theorem result81 : Row 81 :=
  of_replay 81 (by decide) row81 (some index81) (by kernel_check_true) tags81 replay81

private theorem result83 : Row 83 :=
  of_replay 83 (by decide) row83 (some index83) (by kernel_check_true) tags83 replay83

private theorem result84 : Row 84 :=
  of_replay 84 (by decide) row84 (some index84) (by kernel_check_true) tags84 replay84

def keys05 : List ℕ := [72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 83, 84]

theorem rows05 : Rows keys05 :=
  (cons result72 (cons result73 (cons result74 (cons result75 (cons result76 (cons result77 (cons result78 (cons result79 (cons result80 (cons result81 (cons result83 (cons result84 empty))))))))))))

end Levine.RankThreeLowCharts
