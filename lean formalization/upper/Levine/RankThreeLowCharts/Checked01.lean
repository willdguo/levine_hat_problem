import Levine.RankThreeLowCharts.Bridge
import Levine.RankThreeLowCharts.Replay0017
import Levine.RankThreeLowCharts.Replay0018
import Levine.RankThreeLowCharts.Replay0019
import Levine.RankThreeLowCharts.Replay0020
import Levine.RankThreeLowCharts.Replay0021
import Levine.RankThreeLowCharts.Replay0022
import Levine.RankThreeLowCharts.Replay0023
import Levine.RankThreeLowCharts.Replay0024
import Levine.RankThreeLowCharts.Replay0025
import Levine.RankThreeLowCharts.Replay0026
import Levine.RankThreeLowCharts.Replay0027
import Levine.RankThreeLowCharts.Replay0028

namespace Levine.RankThreeLowCharts

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem result17 : Row 17 :=
  of_replay 17 (by decide) row17 none (by kernel_check_true) tags17 replay17

private theorem result18 : Row 18 :=
  of_replay 18 (by decide) row18 none (by kernel_check_true) tags18 replay18

private theorem result19 : Row 19 :=
  of_replay 19 (by decide) row19 none (by kernel_check_true) tags19 replay19

private theorem result20 : Row 20 :=
  of_replay 20 (by decide) row20 (some index20) (by kernel_check_true) tags20 replay20

private theorem result21 : Row 21 :=
  of_replay 21 (by decide) row21 none (by kernel_check_true) tags21 replay21

private theorem result22 : Row 22 :=
  of_replay 22 (by decide) row22 none (by kernel_check_true) tags22 replay22

private theorem result23 : Row 23 :=
  of_replay 23 (by decide) row23 (some index23) (by kernel_check_true) tags23 replay23

private theorem result24 : Row 24 :=
  of_replay 24 (by decide) row24 (some index24) (by kernel_check_true) tags24 replay24

private theorem result25 : Row 25 :=
  of_replay 25 (by decide) row25 (some index25) (by kernel_check_true) tags25 replay25

private theorem result26 : Row 26 :=
  of_replay 26 (by decide) row26 none (by kernel_check_true) tags26 replay26

private theorem result27 : Row 27 :=
  of_replay 27 (by decide) row27 none (by kernel_check_true) tags27 replay27

private theorem result28 : Row 28 :=
  of_replay 28 (by decide) row28 none (by kernel_check_true) tags28 replay28

def keys01 : List ℕ := [17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28]

theorem rows01 : Rows keys01 :=
  (cons result17 (cons result18 (cons result19 (cons result20 (cons result21 (cons result22 (cons result23 (cons result24 (cons result25 (cons result26 (cons result27 (cons result28 empty))))))))))))

end Levine.RankThreeLowCharts
