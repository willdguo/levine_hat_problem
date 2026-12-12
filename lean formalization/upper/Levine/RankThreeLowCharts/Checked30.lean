import Levine.RankThreeLowCharts.Bridge
import Levine.RankThreeLowCharts.Replay0508
import Levine.RankThreeLowCharts.Replay0509
import Levine.RankThreeLowCharts.Replay0511
import Levine.RankThreeLowCharts.Replay0512
import Levine.RankThreeLowCharts.Replay0513
import Levine.RankThreeLowCharts.Replay0514
import Levine.RankThreeLowCharts.Replay0515
import Levine.RankThreeLowCharts.Replay0516
import Levine.RankThreeLowCharts.Replay0517
import Levine.RankThreeLowCharts.Replay0518
import Levine.RankThreeLowCharts.Replay0519
import Levine.RankThreeLowCharts.Replay0520

namespace Levine.RankThreeLowCharts

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem result508 : Row 508 :=
  of_replay 508 (by decide) row508 none (by kernel_check_true) tags508 replay508

private theorem result509 : Row 509 :=
  of_replay 509 (by decide) row509 (some index509) (by kernel_check_true) tags509 replay509

private theorem result511 : Row 511 :=
  of_replay 511 (by decide) row511 none (by kernel_check_true) tags511 replay511

private theorem result512 : Row 512 :=
  of_replay 512 (by decide) row512 (some index512) (by kernel_check_true) tags512 replay512

private theorem result513 : Row 513 :=
  of_replay 513 (by decide) row513 (some index513) (by kernel_check_true) tags513 replay513

private theorem result514 : Row 514 :=
  of_replay 514 (by decide) row514 (some index514) (by kernel_check_true) tags514 replay514

private theorem result515 : Row 515 :=
  of_replay 515 (by decide) row515 (some index515) (by kernel_check_true) tags515 replay515

private theorem result516 : Row 516 :=
  of_replay 516 (by decide) row516 (some index516) (by kernel_check_true) tags516 replay516

private theorem result517 : Row 517 :=
  of_replay 517 (by decide) row517 none (by kernel_check_true) tags517 replay517

private theorem result518 : Row 518 :=
  of_replay 518 (by decide) row518 (some index518) (by kernel_check_true) tags518 replay518

private theorem result519 : Row 519 :=
  of_replay 519 (by decide) row519 (some index519) (by kernel_check_true) tags519 replay519

private theorem result520 : Row 520 :=
  of_replay 520 (by decide) row520 (some index520) (by kernel_check_true) tags520 replay520

def keys30 : List ℕ := [508, 509, 511, 512, 513, 514, 515, 516, 517, 518, 519, 520]

theorem rows30 : Rows keys30 :=
  (cons result508 (cons result509 (cons result511 (cons result512 (cons result513 (cons result514 (cons result515 (cons result516 (cons result517 (cons result518 (cons result519 (cons result520 empty))))))))))))

end Levine.RankThreeLowCharts
