import Levine.RankThreeLowCharts.Bridge
import Levine.RankThreeLowCharts.Replay0319
import Levine.RankThreeLowCharts.Replay0321
import Levine.RankThreeLowCharts.Replay0323
import Levine.RankThreeLowCharts.Replay0324
import Levine.RankThreeLowCharts.Replay0325
import Levine.RankThreeLowCharts.Replay0326
import Levine.RankThreeLowCharts.Replay0328
import Levine.RankThreeLowCharts.Replay0329
import Levine.RankThreeLowCharts.Replay0331
import Levine.RankThreeLowCharts.Replay0332
import Levine.RankThreeLowCharts.Replay0333
import Levine.RankThreeLowCharts.Replay0334

namespace Levine.RankThreeLowCharts

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem result319 : Row 319 :=
  of_replay 319 (by decide) row319 none (by kernel_check_true) tags319 replay319

private theorem result321 : Row 321 :=
  of_replay 321 (by decide) row321 none (by kernel_check_true) tags321 replay321

private theorem result323 : Row 323 :=
  of_replay 323 (by decide) row323 none (by kernel_check_true) tags323 replay323

private theorem result324 : Row 324 :=
  of_replay 324 (by decide) row324 none (by kernel_check_true) tags324 replay324

private theorem result325 : Row 325 :=
  of_replay 325 (by decide) row325 none (by kernel_check_true) tags325 replay325

private theorem result326 : Row 326 :=
  of_replay 326 (by decide) row326 none (by kernel_check_true) tags326 replay326

private theorem result328 : Row 328 :=
  of_replay 328 (by decide) row328 (some index328) (by kernel_check_true) tags328 replay328

private theorem result329 : Row 329 :=
  of_replay 329 (by decide) row329 none (by kernel_check_true) tags329 replay329

private theorem result331 : Row 331 :=
  of_replay 331 (by decide) row331 (some index331) (by kernel_check_true) tags331 replay331

private theorem result332 : Row 332 :=
  of_replay 332 (by decide) row332 (some index332) (by kernel_check_true) tags332 replay332

private theorem result333 : Row 333 :=
  of_replay 333 (by decide) row333 none (by kernel_check_true) tags333 replay333

private theorem result334 : Row 334 :=
  of_replay 334 (by decide) row334 none (by kernel_check_true) tags334 replay334

def keys19 : List ℕ := [319, 321, 323, 324, 325, 326, 328, 329, 331, 332, 333, 334]

theorem rows19 : Rows keys19 :=
  (cons result319 (cons result321 (cons result323 (cons result324 (cons result325 (cons result326 (cons result328 (cons result329 (cons result331 (cons result332 (cons result333 (cons result334 empty))))))))))))

end Levine.RankThreeLowCharts
