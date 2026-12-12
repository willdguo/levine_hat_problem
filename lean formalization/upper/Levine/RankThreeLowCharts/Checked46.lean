import Levine.RankThreeLowCharts.Bridge
import Levine.RankThreeLowCharts.Replay1042
import Levine.RankThreeLowCharts.Replay1043
import Levine.RankThreeLowCharts.Replay1044
import Levine.RankThreeLowCharts.Replay1045
import Levine.RankThreeLowCharts.Replay1046
import Levine.RankThreeLowCharts.Replay1047
import Levine.RankThreeLowCharts.Replay1048
import Levine.RankThreeLowCharts.Replay1049
import Levine.RankThreeLowCharts.Replay1051
import Levine.RankThreeLowCharts.Replay1058
import Levine.RankThreeLowCharts.Replay1061
import Levine.RankThreeLowCharts.Replay1062

namespace Levine.RankThreeLowCharts

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem result1042 : Row 1042 :=
  of_replay 1042 (by decide) row1042 none (by kernel_check_true) tags1042 replay1042

private theorem result1043 : Row 1043 :=
  of_replay 1043 (by decide) row1043 (some index1043) (by kernel_check_true) tags1043 replay1043

private theorem result1044 : Row 1044 :=
  of_replay 1044 (by decide) row1044 (some index1044) (by kernel_check_true) tags1044 replay1044

private theorem result1045 : Row 1045 :=
  of_replay 1045 (by decide) row1045 none (by kernel_check_true) tags1045 replay1045

private theorem result1046 : Row 1046 :=
  of_replay 1046 (by decide) row1046 none (by kernel_check_true) tags1046 replay1046

private theorem result1047 : Row 1047 :=
  of_replay 1047 (by decide) row1047 none (by kernel_check_true) tags1047 replay1047

private theorem result1048 : Row 1048 :=
  of_replay 1048 (by decide) row1048 (some index1048) (by kernel_check_true) tags1048 replay1048

private theorem result1049 : Row 1049 :=
  of_replay 1049 (by decide) row1049 (some index1049) (by kernel_check_true) tags1049 replay1049

private theorem result1051 : Row 1051 :=
  of_replay 1051 (by decide) row1051 (some index1051) (by kernel_check_true) tags1051 replay1051

private theorem result1058 : Row 1058 :=
  of_replay 1058 (by decide) row1058 none (by kernel_check_true) tags1058 replay1058

private theorem result1061 : Row 1061 :=
  of_replay 1061 (by decide) row1061 none (by kernel_check_true) tags1061 replay1061

private theorem result1062 : Row 1062 :=
  of_replay 1062 (by decide) row1062 none (by kernel_check_true) tags1062 replay1062

def keys46 : List ℕ := [1042, 1043, 1044, 1045, 1046, 1047, 1048, 1049, 1051, 1058, 1061, 1062]

theorem rows46 : Rows keys46 :=
  (cons result1042 (cons result1043 (cons result1044 (cons result1045 (cons result1046 (cons result1047 (cons result1048 (cons result1049 (cons result1051 (cons result1058 (cons result1061 (cons result1062 empty))))))))))))

end Levine.RankThreeLowCharts
