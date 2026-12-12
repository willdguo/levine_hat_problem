import Levine.RankThreeLowCharts.Bridge
import Levine.RankThreeLowCharts.Replay0029
import Levine.RankThreeLowCharts.Replay0030
import Levine.RankThreeLowCharts.Replay0031
import Levine.RankThreeLowCharts.Replay0032
import Levine.RankThreeLowCharts.Replay0033
import Levine.RankThreeLowCharts.Replay0034
import Levine.RankThreeLowCharts.Replay0035
import Levine.RankThreeLowCharts.Replay0036
import Levine.RankThreeLowCharts.Replay0037
import Levine.RankThreeLowCharts.Replay0038
import Levine.RankThreeLowCharts.Replay0039
import Levine.RankThreeLowCharts.Replay0040

namespace Levine.RankThreeLowCharts

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem result29 : Row 29 :=
  of_replay 29 (by decide) row29 none (by kernel_check_true) tags29 replay29

private theorem result30 : Row 30 :=
  of_replay 30 (by decide) row30 (some index30) (by kernel_check_true) tags30 replay30

private theorem result31 : Row 31 :=
  of_replay 31 (by decide) row31 (some index31) (by kernel_check_true) tags31 replay31

private theorem result32 : Row 32 :=
  of_replay 32 (by decide) row32 none (by kernel_check_true) tags32 replay32

private theorem result33 : Row 33 :=
  of_replay 33 (by decide) row33 none (by kernel_check_true) tags33 replay33

private theorem result34 : Row 34 :=
  of_replay 34 (by decide) row34 (some index34) (by kernel_check_true) tags34 replay34

private theorem result35 : Row 35 :=
  of_replay 35 (by decide) row35 none (by kernel_check_true) tags35 replay35

private theorem result36 : Row 36 :=
  of_replay 36 (by decide) row36 none (by kernel_check_true) tags36 replay36

private theorem result37 : Row 37 :=
  of_replay 37 (by decide) row37 none (by kernel_check_true) tags37 replay37

private theorem result38 : Row 38 :=
  of_replay 38 (by decide) row38 none (by kernel_check_true) tags38 replay38

private theorem result39 : Row 39 :=
  of_replay 39 (by decide) row39 none (by kernel_check_true) tags39 replay39

private theorem result40 : Row 40 :=
  of_replay 40 (by decide) row40 none (by kernel_check_true) tags40 replay40

def keys02 : List ℕ := [29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40]

theorem rows02 : Rows keys02 :=
  (cons result29 (cons result30 (cons result31 (cons result32 (cons result33 (cons result34 (cons result35 (cons result36 (cons result37 (cons result38 (cons result39 (cons result40 empty))))))))))))

end Levine.RankThreeLowCharts
