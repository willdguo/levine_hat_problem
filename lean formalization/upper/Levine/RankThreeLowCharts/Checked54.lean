import Levine.RankThreeLowCharts.Bridge
import Levine.RankThreeLowCharts.Replay1480
import Levine.RankThreeLowCharts.Replay1491
import Levine.RankThreeLowCharts.Replay1500
import Levine.RankThreeLowCharts.Replay1513
import Levine.RankThreeLowCharts.Replay1514
import Levine.RankThreeLowCharts.Replay1519
import Levine.RankThreeLowCharts.Replay1520
import Levine.RankThreeLowCharts.Replay1521

namespace Levine.RankThreeLowCharts

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem result1480 : Row 1480 :=
  of_replay 1480 (by decide) row1480 none (by kernel_check_true) tags1480 replay1480

private theorem result1491 : Row 1491 :=
  of_replay 1491 (by decide) row1491 (some index1491) (by kernel_check_true) tags1491 replay1491

private theorem result1500 : Row 1500 :=
  of_replay 1500 (by decide) row1500 (some index1500) (by kernel_check_true) tags1500 replay1500

private theorem result1513 : Row 1513 :=
  of_replay 1513 (by decide) row1513 (some index1513) (by kernel_check_true) tags1513 replay1513

private theorem result1514 : Row 1514 :=
  of_replay 1514 (by decide) row1514 (some index1514) (by kernel_check_true) tags1514 replay1514

private theorem result1519 : Row 1519 :=
  of_replay 1519 (by decide) row1519 none (by kernel_check_true) tags1519 replay1519

private theorem result1520 : Row 1520 :=
  of_replay 1520 (by decide) row1520 (some index1520) (by kernel_check_true) tags1520 replay1520

private theorem result1521 : Row 1521 :=
  of_replay 1521 (by decide) row1521 none (by kernel_check_true) tags1521 replay1521

def keys54 : List ℕ := [1480, 1491, 1500, 1513, 1514, 1519, 1520, 1521]

theorem rows54 : Rows keys54 :=
  (cons result1480 (cons result1491 (cons result1500 (cons result1513 (cons result1514 (cons result1519 (cons result1520 (cons result1521 empty))))))))

end Levine.RankThreeLowCharts
