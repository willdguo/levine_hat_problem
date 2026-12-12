import Levine.RankThreeLowCharts.Bridge
import Levine.RankThreeLowCharts.Replay1024
import Levine.RankThreeLowCharts.Replay1026
import Levine.RankThreeLowCharts.Replay1027
import Levine.RankThreeLowCharts.Replay1031
import Levine.RankThreeLowCharts.Replay1032
import Levine.RankThreeLowCharts.Replay1033
import Levine.RankThreeLowCharts.Replay1034
import Levine.RankThreeLowCharts.Replay1036
import Levine.RankThreeLowCharts.Replay1037
import Levine.RankThreeLowCharts.Replay1038
import Levine.RankThreeLowCharts.Replay1040
import Levine.RankThreeLowCharts.Replay1041

namespace Levine.RankThreeLowCharts

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem result1024 : Row 1024 :=
  of_replay 1024 (by decide) row1024 (some index1024) (by kernel_check_true) tags1024 replay1024

private theorem result1026 : Row 1026 :=
  of_replay 1026 (by decide) row1026 (some index1026) (by kernel_check_true) tags1026 replay1026

private theorem result1027 : Row 1027 :=
  of_replay 1027 (by decide) row1027 (some index1027) (by kernel_check_true) tags1027 replay1027

private theorem result1031 : Row 1031 :=
  of_replay 1031 (by decide) row1031 none (by kernel_check_true) tags1031 replay1031

private theorem result1032 : Row 1032 :=
  of_replay 1032 (by decide) row1032 none (by kernel_check_true) tags1032 replay1032

private theorem result1033 : Row 1033 :=
  of_replay 1033 (by decide) row1033 (some index1033) (by kernel_check_true) tags1033 replay1033

private theorem result1034 : Row 1034 :=
  of_replay 1034 (by decide) row1034 (some index1034) (by kernel_check_true) tags1034 replay1034

private theorem result1036 : Row 1036 :=
  of_replay 1036 (by decide) row1036 (some index1036) (by kernel_check_true) tags1036 replay1036

private theorem result1037 : Row 1037 :=
  of_replay 1037 (by decide) row1037 (some index1037) (by kernel_check_true) tags1037 replay1037

private theorem result1038 : Row 1038 :=
  of_replay 1038 (by decide) row1038 none (by kernel_check_true) tags1038 replay1038

private theorem result1040 : Row 1040 :=
  of_replay 1040 (by decide) row1040 (some index1040) (by kernel_check_true) tags1040 replay1040

private theorem result1041 : Row 1041 :=
  of_replay 1041 (by decide) row1041 none (by kernel_check_true) tags1041 replay1041

def keys45 : List ℕ := [1024, 1026, 1027, 1031, 1032, 1033, 1034, 1036, 1037, 1038, 1040, 1041]

theorem rows45 : Rows keys45 :=
  (cons result1024 (cons result1026 (cons result1027 (cons result1031 (cons result1032 (cons result1033 (cons result1034 (cons result1036 (cons result1037 (cons result1038 (cons result1040 (cons result1041 empty))))))))))))

end Levine.RankThreeLowCharts
