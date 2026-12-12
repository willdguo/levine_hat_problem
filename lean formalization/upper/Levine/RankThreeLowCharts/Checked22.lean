import Levine.RankThreeLowCharts.Bridge
import Levine.RankThreeLowCharts.Replay0368
import Levine.RankThreeLowCharts.Replay0369
import Levine.RankThreeLowCharts.Replay0370
import Levine.RankThreeLowCharts.Replay0371
import Levine.RankThreeLowCharts.Replay0372
import Levine.RankThreeLowCharts.Replay0373
import Levine.RankThreeLowCharts.Replay0374
import Levine.RankThreeLowCharts.Replay0375
import Levine.RankThreeLowCharts.Replay0376
import Levine.RankThreeLowCharts.Replay0377
import Levine.RankThreeLowCharts.Replay0378
import Levine.RankThreeLowCharts.Replay0379

namespace Levine.RankThreeLowCharts

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem result368 : Row 368 :=
  of_replay 368 (by decide) row368 (some index368) (by kernel_check_true) tags368 replay368

private theorem result369 : Row 369 :=
  of_replay 369 (by decide) row369 (some index369) (by kernel_check_true) tags369 replay369

private theorem result370 : Row 370 :=
  of_replay 370 (by decide) row370 (some index370) (by kernel_check_true) tags370 replay370

private theorem result371 : Row 371 :=
  of_replay 371 (by decide) row371 (some index371) (by kernel_check_true) tags371 replay371

private theorem result372 : Row 372 :=
  of_replay 372 (by decide) row372 (some index372) (by kernel_check_true) tags372 replay372

private theorem result373 : Row 373 :=
  of_replay 373 (by decide) row373 (some index373) (by kernel_check_true) tags373 replay373

private theorem result374 : Row 374 :=
  of_replay 374 (by decide) row374 (some index374) (by kernel_check_true) tags374 replay374

private theorem result375 : Row 375 :=
  of_replay 375 (by decide) row375 (some index375) (by kernel_check_true) tags375 replay375

private theorem result376 : Row 376 :=
  of_replay 376 (by decide) row376 (some index376) (by kernel_check_true) tags376 replay376

private theorem result377 : Row 377 :=
  of_replay 377 (by decide) row377 (some index377) (by kernel_check_true) tags377 replay377

private theorem result378 : Row 378 :=
  of_replay 378 (by decide) row378 none (by kernel_check_true) tags378 replay378

private theorem result379 : Row 379 :=
  of_replay 379 (by decide) row379 (some index379) (by kernel_check_true) tags379 replay379

def keys22 : List ℕ := [368, 369, 370, 371, 372, 373, 374, 375, 376, 377, 378, 379]

theorem rows22 : Rows keys22 :=
  (cons result368 (cons result369 (cons result370 (cons result371 (cons result372 (cons result373 (cons result374 (cons result375 (cons result376 (cons result377 (cons result378 (cons result379 empty))))))))))))

end Levine.RankThreeLowCharts
