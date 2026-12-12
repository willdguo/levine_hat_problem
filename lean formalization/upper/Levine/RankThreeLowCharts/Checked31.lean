import Levine.RankThreeLowCharts.Bridge
import Levine.RankThreeLowCharts.Replay0521
import Levine.RankThreeLowCharts.Replay0522
import Levine.RankThreeLowCharts.Replay0523
import Levine.RankThreeLowCharts.Replay0524
import Levine.RankThreeLowCharts.Replay0525
import Levine.RankThreeLowCharts.Replay0526
import Levine.RankThreeLowCharts.Replay0527
import Levine.RankThreeLowCharts.Replay0529
import Levine.RankThreeLowCharts.Replay0530
import Levine.RankThreeLowCharts.Replay0532
import Levine.RankThreeLowCharts.Replay0533
import Levine.RankThreeLowCharts.Replay0535

namespace Levine.RankThreeLowCharts

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem result521 : Row 521 :=
  of_replay 521 (by decide) row521 (some index521) (by kernel_check_true) tags521 replay521

private theorem result522 : Row 522 :=
  of_replay 522 (by decide) row522 (some index522) (by kernel_check_true) tags522 replay522

private theorem result523 : Row 523 :=
  of_replay 523 (by decide) row523 (some index523) (by kernel_check_true) tags523 replay523

private theorem result524 : Row 524 :=
  of_replay 524 (by decide) row524 (some index524) (by kernel_check_true) tags524 replay524

private theorem result525 : Row 525 :=
  of_replay 525 (by decide) row525 (some index525) (by kernel_check_true) tags525 replay525

private theorem result526 : Row 526 :=
  of_replay 526 (by decide) row526 (some index526) (by kernel_check_true) tags526 replay526

private theorem result527 : Row 527 :=
  of_replay 527 (by decide) row527 none (by kernel_check_true) tags527 replay527

private theorem result529 : Row 529 :=
  of_replay 529 (by decide) row529 none (by kernel_check_true) tags529 replay529

private theorem result530 : Row 530 :=
  of_replay 530 (by decide) row530 none (by kernel_check_true) tags530 replay530

private theorem result532 : Row 532 :=
  of_replay 532 (by decide) row532 none (by kernel_check_true) tags532 replay532

private theorem result533 : Row 533 :=
  of_replay 533 (by decide) row533 (some index533) (by kernel_check_true) tags533 replay533

private theorem result535 : Row 535 :=
  of_replay 535 (by decide) row535 none (by kernel_check_true) tags535 replay535

def keys31 : List ℕ := [521, 522, 523, 524, 525, 526, 527, 529, 530, 532, 533, 535]

theorem rows31 : Rows keys31 :=
  (cons result521 (cons result522 (cons result523 (cons result524 (cons result525 (cons result526 (cons result527 (cons result529 (cons result530 (cons result532 (cons result533 (cons result535 empty))))))))))))

end Levine.RankThreeLowCharts
