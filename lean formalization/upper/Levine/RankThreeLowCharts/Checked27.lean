import Levine.RankThreeLowCharts.Bridge
import Levine.RankThreeLowCharts.Replay0451
import Levine.RankThreeLowCharts.Replay0452
import Levine.RankThreeLowCharts.Replay0454
import Levine.RankThreeLowCharts.Replay0456
import Levine.RankThreeLowCharts.Replay0458
import Levine.RankThreeLowCharts.Replay0461
import Levine.RankThreeLowCharts.Replay0462
import Levine.RankThreeLowCharts.Replay0464
import Levine.RankThreeLowCharts.Replay0465
import Levine.RankThreeLowCharts.Replay0466
import Levine.RankThreeLowCharts.Replay0467
import Levine.RankThreeLowCharts.Replay0470

namespace Levine.RankThreeLowCharts

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem result451 : Row 451 :=
  of_replay 451 (by decide) row451 (some index451) (by kernel_check_true) tags451 replay451

private theorem result452 : Row 452 :=
  of_replay 452 (by decide) row452 none (by kernel_check_true) tags452 replay452

private theorem result454 : Row 454 :=
  of_replay 454 (by decide) row454 (some index454) (by kernel_check_true) tags454 replay454

private theorem result456 : Row 456 :=
  of_replay 456 (by decide) row456 (some index456) (by kernel_check_true) tags456 replay456

private theorem result458 : Row 458 :=
  of_replay 458 (by decide) row458 (some index458) (by kernel_check_true) tags458 replay458

private theorem result461 : Row 461 :=
  of_replay 461 (by decide) row461 none (by kernel_check_true) tags461 replay461

private theorem result462 : Row 462 :=
  of_replay 462 (by decide) row462 (some index462) (by kernel_check_true) tags462 replay462

private theorem result464 : Row 464 :=
  of_replay 464 (by decide) row464 none (by kernel_check_true) tags464 replay464

private theorem result465 : Row 465 :=
  of_replay 465 (by decide) row465 (some index465) (by kernel_check_true) tags465 replay465

private theorem result466 : Row 466 :=
  of_replay 466 (by decide) row466 (some index466) (by kernel_check_true) tags466 replay466

private theorem result467 : Row 467 :=
  of_replay 467 (by decide) row467 (some index467) (by kernel_check_true) tags467 replay467

private theorem result470 : Row 470 :=
  of_replay 470 (by decide) row470 (some index470) (by kernel_check_true) tags470 replay470

def keys27 : List ℕ := [451, 452, 454, 456, 458, 461, 462, 464, 465, 466, 467, 470]

theorem rows27 : Rows keys27 :=
  (cons result451 (cons result452 (cons result454 (cons result456 (cons result458 (cons result461 (cons result462 (cons result464 (cons result465 (cons result466 (cons result467 (cons result470 empty))))))))))))

end Levine.RankThreeLowCharts
