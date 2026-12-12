import Levine.RankThreeLowCharts.Bridge
import Levine.RankThreeLowCharts.Replay0041
import Levine.RankThreeLowCharts.Replay0044
import Levine.RankThreeLowCharts.Replay0045
import Levine.RankThreeLowCharts.Replay0046
import Levine.RankThreeLowCharts.Replay0047
import Levine.RankThreeLowCharts.Replay0048
import Levine.RankThreeLowCharts.Replay0051
import Levine.RankThreeLowCharts.Replay0052
import Levine.RankThreeLowCharts.Replay0053
import Levine.RankThreeLowCharts.Replay0054
import Levine.RankThreeLowCharts.Replay0055
import Levine.RankThreeLowCharts.Replay0056

namespace Levine.RankThreeLowCharts

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem result41 : Row 41 :=
  of_replay 41 (by decide) row41 (some index41) (by kernel_check_true) tags41 replay41

private theorem result44 : Row 44 :=
  of_replay 44 (by decide) row44 (some index44) (by kernel_check_true) tags44 replay44

private theorem result45 : Row 45 :=
  of_replay 45 (by decide) row45 (some index45) (by kernel_check_true) tags45 replay45

private theorem result46 : Row 46 :=
  of_replay 46 (by decide) row46 none (by kernel_check_true) tags46 replay46

private theorem result47 : Row 47 :=
  of_replay 47 (by decide) row47 (some index47) (by kernel_check_true) tags47 replay47

private theorem result48 : Row 48 :=
  of_replay 48 (by decide) row48 none (by kernel_check_true) tags48 replay48

private theorem result51 : Row 51 :=
  of_replay 51 (by decide) row51 (some index51) (by kernel_check_true) tags51 replay51

private theorem result52 : Row 52 :=
  of_replay 52 (by decide) row52 (some index52) (by kernel_check_true) tags52 replay52

private theorem result53 : Row 53 :=
  of_replay 53 (by decide) row53 (some index53) (by kernel_check_true) tags53 replay53

private theorem result54 : Row 54 :=
  of_replay 54 (by decide) row54 (some index54) (by kernel_check_true) tags54 replay54

private theorem result55 : Row 55 :=
  of_replay 55 (by decide) row55 (some index55) (by kernel_check_true) tags55 replay55

private theorem result56 : Row 56 :=
  of_replay 56 (by decide) row56 (some index56) (by kernel_check_true) tags56 replay56

def keys03 : List ℕ := [41, 44, 45, 46, 47, 48, 51, 52, 53, 54, 55, 56]

theorem rows03 : Rows keys03 :=
  (cons result41 (cons result44 (cons result45 (cons result46 (cons result47 (cons result48 (cons result51 (cons result52 (cons result53 (cons result54 (cons result55 (cons result56 empty))))))))))))

end Levine.RankThreeLowCharts
