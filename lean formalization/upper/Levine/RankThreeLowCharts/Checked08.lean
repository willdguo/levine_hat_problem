import Levine.RankThreeLowCharts.Bridge
import Levine.RankThreeLowCharts.Replay0112
import Levine.RankThreeLowCharts.Replay0114
import Levine.RankThreeLowCharts.Replay0115
import Levine.RankThreeLowCharts.Replay0116
import Levine.RankThreeLowCharts.Replay0117
import Levine.RankThreeLowCharts.Replay0118
import Levine.RankThreeLowCharts.Replay0119
import Levine.RankThreeLowCharts.Replay0120
import Levine.RankThreeLowCharts.Replay0121
import Levine.RankThreeLowCharts.Replay0122
import Levine.RankThreeLowCharts.Replay0123
import Levine.RankThreeLowCharts.Replay0124

namespace Levine.RankThreeLowCharts

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem result112 : Row 112 :=
  of_replay 112 (by decide) row112 none (by kernel_check_true) tags112 replay112

private theorem result114 : Row 114 :=
  of_replay 114 (by decide) row114 (some index114) (by kernel_check_true) tags114 replay114

private theorem result115 : Row 115 :=
  of_replay 115 (by decide) row115 (some index115) (by kernel_check_true) tags115 replay115

private theorem result116 : Row 116 :=
  of_replay 116 (by decide) row116 none (by kernel_check_true) tags116 replay116

private theorem result117 : Row 117 :=
  of_replay 117 (by decide) row117 none (by kernel_check_true) tags117 replay117

private theorem result118 : Row 118 :=
  of_replay 118 (by decide) row118 none (by kernel_check_true) tags118 replay118

private theorem result119 : Row 119 :=
  of_replay 119 (by decide) row119 (some index119) (by kernel_check_true) tags119 replay119

private theorem result120 : Row 120 :=
  of_replay 120 (by decide) row120 (some index120) (by kernel_check_true) tags120 replay120

private theorem result121 : Row 121 :=
  of_replay 121 (by decide) row121 (some index121) (by kernel_check_true) tags121 replay121

private theorem result122 : Row 122 :=
  of_replay 122 (by decide) row122 none (by kernel_check_true) tags122 replay122

private theorem result123 : Row 123 :=
  of_replay 123 (by decide) row123 (some index123) (by kernel_check_true) tags123 replay123

private theorem result124 : Row 124 :=
  of_replay 124 (by decide) row124 none (by kernel_check_true) tags124 replay124

def keys08 : List ℕ := [112, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124]

theorem rows08 : Rows keys08 :=
  (cons result112 (cons result114 (cons result115 (cons result116 (cons result117 (cons result118 (cons result119 (cons result120 (cons result121 (cons result122 (cons result123 (cons result124 empty))))))))))))

end Levine.RankThreeLowCharts
