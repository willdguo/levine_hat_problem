import Levine.RankThreeLowCharts.Bridge
import Levine.RankThreeLowCharts.Replay0000
import Levine.RankThreeLowCharts.Replay0002
import Levine.RankThreeLowCharts.Replay0004
import Levine.RankThreeLowCharts.Replay0005
import Levine.RankThreeLowCharts.Replay0006
import Levine.RankThreeLowCharts.Replay0007
import Levine.RankThreeLowCharts.Replay0009
import Levine.RankThreeLowCharts.Replay0011
import Levine.RankThreeLowCharts.Replay0013
import Levine.RankThreeLowCharts.Replay0014
import Levine.RankThreeLowCharts.Replay0015
import Levine.RankThreeLowCharts.Replay0016

namespace Levine.RankThreeLowCharts

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem result0 : Row 0 :=
  of_replay 0 (by decide) row0 (some index0) (by kernel_check_true) tags0 replay0

private theorem result2 : Row 2 :=
  of_replay 2 (by decide) row2 (some index2) (by kernel_check_true) tags2 replay2

private theorem result4 : Row 4 :=
  of_replay 4 (by decide) row4 (some index4) (by kernel_check_true) tags4 replay4

private theorem result5 : Row 5 :=
  of_replay 5 (by decide) row5 (some index5) (by kernel_check_true) tags5 replay5

private theorem result6 : Row 6 :=
  of_replay 6 (by decide) row6 (some index6) (by kernel_check_true) tags6 replay6

private theorem result7 : Row 7 :=
  of_replay 7 (by decide) row7 (some index7) (by kernel_check_true) tags7 replay7

private theorem result9 : Row 9 :=
  of_replay 9 (by decide) row9 (some index9) (by kernel_check_true) tags9 replay9

private theorem result11 : Row 11 :=
  of_replay 11 (by decide) row11 none (by kernel_check_true) tags11 replay11

private theorem result13 : Row 13 :=
  of_replay 13 (by decide) row13 (some index13) (by kernel_check_true) tags13 replay13

private theorem result14 : Row 14 :=
  of_replay 14 (by decide) row14 (some index14) (by kernel_check_true) tags14 replay14

private theorem result15 : Row 15 :=
  of_replay 15 (by decide) row15 none (by kernel_check_true) tags15 replay15

private theorem result16 : Row 16 :=
  of_replay 16 (by decide) row16 (some index16) (by kernel_check_true) tags16 replay16

def keys00 : List ℕ := [0, 2, 4, 5, 6, 7, 9, 11, 13, 14, 15, 16]

theorem rows00 : Rows keys00 :=
  (cons result0 (cons result2 (cons result4 (cons result5 (cons result6 (cons result7 (cons result9 (cons result11 (cons result13 (cons result14 (cons result15 (cons result16 empty))))))))))))

end Levine.RankThreeLowCharts
