import Levine.RankThreeLowCharts.Insert
import Levine.RankThreeLowCharts.Replay0974
import Levine.RankThreeLowCharts.Replay0978
import Levine.RankThreeLowCharts.Replay0982
import Levine.RankThreeLowCharts.Replay0983
import Levine.RankThreeLowCharts.Replay0984
import Levine.RankThreeLowCharts.Replay0986
import Levine.RankThreeLowCharts.Replay0990
import Levine.RankThreeLowCharts.Replay0993
import Levine.RankThreeLowCharts.Replay0994
import Levine.RankThreeLowCharts.Replay1013
import Levine.RankThreeLowCharts.Replay1018
import Levine.RankThreeLowCharts.Replay1023

namespace Levine.RankThreeLowCharts

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem result974 : Row 974 :=
  of_insert 974 (by decide) row974 index974 (by kernel_check_true) tags974 replay974

private theorem result978 : Row 978 :=
  of_insert 978 (by decide) row978 index978 (by kernel_check_true) tags978 replay978

private theorem result982 : Row 982 :=
  of_insert 982 (by decide) row982 index982 (by kernel_check_true) tags982 replay982

private theorem result983 : Row 983 :=
  of_insert 983 (by decide) row983 index983 (by kernel_check_true) tags983 replay983

private theorem result984 : Row 984 :=
  of_insert 984 (by decide) row984 index984 (by kernel_check_true) tags984 replay984

private theorem result986 : Row 986 :=
  of_insert 986 (by decide) row986 index986 (by kernel_check_true) tags986 replay986

private theorem result990 : Row 990 :=
  of_insert 990 (by decide) row990 index990 (by kernel_check_true) tags990 replay990

private theorem result993 : Row 993 :=
  of_insert 993 (by decide) row993 index993 (by kernel_check_true) tags993 replay993

private theorem result994 : Row 994 :=
  of_replay 994 (by decide) row994 none (by kernel_check_true) tags994 replay994

private theorem result1013 : Row 1013 :=
  of_insert 1013 (by decide) row1013 index1013 (by kernel_check_true) tags1013 replay1013

private theorem result1018 : Row 1018 :=
  of_insert 1018 (by decide) row1018 index1018 (by kernel_check_true) tags1018 replay1018

private theorem result1023 : Row 1023 :=
  of_replay 1023 (by decide) row1023 none (by kernel_check_true) tags1023 replay1023

def keys44 : List ℕ := [974, 978, 982, 983, 984, 986, 990, 993, 994, 1013, 1018, 1023]

theorem rows44 : Rows keys44 :=
  (cons result974 (cons result978 (cons result982 (cons result983 (cons result984 (cons result986 (cons result990 (cons result993 (cons result994 (cons result1013 (cons result1018 (cons result1023 empty))))))))))))

end Levine.RankThreeLowCharts
