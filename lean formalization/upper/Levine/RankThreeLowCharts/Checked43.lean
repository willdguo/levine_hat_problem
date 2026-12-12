import Levine.RankThreeLowCharts.Bridge
import Levine.RankThreeLowCharts.Replay0898
import Levine.RankThreeLowCharts.Replay0899
import Levine.RankThreeLowCharts.Replay0904
import Levine.RankThreeLowCharts.Replay0906
import Levine.RankThreeLowCharts.Replay0915
import Levine.RankThreeLowCharts.Replay0918
import Levine.RankThreeLowCharts.Replay0922
import Levine.RankThreeLowCharts.Replay0923
import Levine.RankThreeLowCharts.Replay0966
import Levine.RankThreeLowCharts.Replay0971
import Levine.RankThreeLowCharts.Replay0972
import Levine.RankThreeLowCharts.Replay0973

namespace Levine.RankThreeLowCharts

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem result898 : Row 898 :=
  of_replay 898 (by decide) row898 (some index898) (by kernel_check_true) tags898 replay898

private theorem result899 : Row 899 :=
  of_replay 899 (by decide) row899 (some index899) (by kernel_check_true) tags899 replay899

private theorem result904 : Row 904 :=
  of_replay 904 (by decide) row904 (some index904) (by kernel_check_true) tags904 replay904

private theorem result906 : Row 906 :=
  of_replay 906 (by decide) row906 (some index906) (by kernel_check_true) tags906 replay906

private theorem result915 : Row 915 :=
  of_replay 915 (by decide) row915 (some index915) (by kernel_check_true) tags915 replay915

private theorem result918 : Row 918 :=
  of_replay 918 (by decide) row918 (some index918) (by kernel_check_true) tags918 replay918

private theorem result922 : Row 922 :=
  of_replay 922 (by decide) row922 none (by kernel_check_true) tags922 replay922

private theorem result923 : Row 923 :=
  of_replay 923 (by decide) row923 none (by kernel_check_true) tags923 replay923

private theorem result966 : Row 966 :=
  of_replay 966 (by decide) row966 (some index966) (by kernel_check_true) tags966 replay966

private theorem result971 : Row 971 :=
  of_replay 971 (by decide) row971 (some index971) (by kernel_check_true) tags971 replay971

private theorem result972 : Row 972 :=
  of_replay 972 (by decide) row972 (some index972) (by kernel_check_true) tags972 replay972

private theorem result973 : Row 973 :=
  of_replay 973 (by decide) row973 (some index973) (by kernel_check_true) tags973 replay973

def keys43 : List ℕ := [898, 899, 904, 906, 915, 918, 922, 923, 966, 971, 972, 973]

theorem rows43 : Rows keys43 :=
  (cons result898 (cons result899 (cons result904 (cons result906 (cons result915 (cons result918 (cons result922 (cons result923 (cons result966 (cons result971 (cons result972 (cons result973 empty))))))))))))

end Levine.RankThreeLowCharts
