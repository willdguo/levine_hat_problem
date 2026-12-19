import Levine.RankThreeLowCharts.Insert
import Levine.RankThreeLowCharts.Replay0436
import Levine.RankThreeLowCharts.Replay0437
import Levine.RankThreeLowCharts.Replay0438
import Levine.RankThreeLowCharts.Replay0439
import Levine.RankThreeLowCharts.Replay0440
import Levine.RankThreeLowCharts.Replay0441
import Levine.RankThreeLowCharts.Replay0442
import Levine.RankThreeLowCharts.Replay0444
import Levine.RankThreeLowCharts.Replay0445
import Levine.RankThreeLowCharts.Replay0446
import Levine.RankThreeLowCharts.Replay0448
import Levine.RankThreeLowCharts.Replay0450

namespace Levine.RankThreeLowCharts

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem result436 : Row 436 :=
  of_insert 436 (by decide) row436 index436 (by kernel_check_true) tags436 replay436

private theorem result437 : Row 437 :=
  of_insert 437 (by decide) row437 index437 (by kernel_check_true) tags437 replay437

private theorem result438 : Row 438 :=
  of_insert 438 (by decide) row438 index438 (by kernel_check_true) tags438 replay438

private theorem result439 : Row 439 :=
  of_insert 439 (by decide) row439 index439 (by kernel_check_true) tags439 replay439

private theorem result440 : Row 440 :=
  of_insert 440 (by decide) row440 index440 (by kernel_check_true) tags440 replay440

private theorem result441 : Row 441 :=
  of_insert 441 (by decide) row441 index441 (by kernel_check_true) tags441 replay441

private theorem result442 : Row 442 :=
  of_insert 442 (by decide) row442 index442 (by kernel_check_true) tags442 replay442

private theorem result444 : Row 444 :=
  of_replay 444 (by decide) row444 none (by kernel_check_true) tags444 replay444

private theorem result445 : Row 445 :=
  of_insert 445 (by decide) row445 index445 (by kernel_check_true) tags445 replay445

private theorem result446 : Row 446 :=
  of_replay 446 (by decide) row446 none (by kernel_check_true) tags446 replay446

private theorem result448 : Row 448 :=
  of_insert 448 (by decide) row448 index448 (by kernel_check_true) tags448 replay448

private theorem result450 : Row 450 :=
  of_insert 450 (by decide) row450 index450 (by kernel_check_true) tags450 replay450

def keys26 : List ℕ := [436, 437, 438, 439, 440, 441, 442, 444, 445, 446, 448, 450]

theorem rows26 : Rows keys26 :=
  (cons result436 (cons result437 (cons result438 (cons result439 (cons result440 (cons result441 (cons result442 (cons result444 (cons result445 (cons result446 (cons result448 (cons result450 empty))))))))))))

end Levine.RankThreeLowCharts
