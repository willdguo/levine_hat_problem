import Levine.RankThreeLowCharts.Bridge
import Levine.RankThreeLowCharts.Replay0355
import Levine.RankThreeLowCharts.Replay0356
import Levine.RankThreeLowCharts.Replay0357
import Levine.RankThreeLowCharts.Replay0358
import Levine.RankThreeLowCharts.Replay0359
import Levine.RankThreeLowCharts.Replay0361
import Levine.RankThreeLowCharts.Replay0362
import Levine.RankThreeLowCharts.Replay0363
import Levine.RankThreeLowCharts.Replay0364
import Levine.RankThreeLowCharts.Replay0365
import Levine.RankThreeLowCharts.Replay0366
import Levine.RankThreeLowCharts.Replay0367

namespace Levine.RankThreeLowCharts

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem result355 : Row 355 :=
  of_replay 355 (by decide) row355 none (by kernel_check_true) tags355 replay355

private theorem result356 : Row 356 :=
  of_replay 356 (by decide) row356 none (by kernel_check_true) tags356 replay356

private theorem result357 : Row 357 :=
  of_replay 357 (by decide) row357 none (by kernel_check_true) tags357 replay357

private theorem result358 : Row 358 :=
  of_replay 358 (by decide) row358 (some index358) (by kernel_check_true) tags358 replay358

private theorem result359 : Row 359 :=
  of_replay 359 (by decide) row359 (some index359) (by kernel_check_true) tags359 replay359

private theorem result361 : Row 361 :=
  of_replay 361 (by decide) row361 none (by kernel_check_true) tags361 replay361

private theorem result362 : Row 362 :=
  of_replay 362 (by decide) row362 none (by kernel_check_true) tags362 replay362

private theorem result363 : Row 363 :=
  of_replay 363 (by decide) row363 none (by kernel_check_true) tags363 replay363

private theorem result364 : Row 364 :=
  of_replay 364 (by decide) row364 (some index364) (by kernel_check_true) tags364 replay364

private theorem result365 : Row 365 :=
  of_replay 365 (by decide) row365 (some index365) (by kernel_check_true) tags365 replay365

private theorem result366 : Row 366 :=
  of_replay 366 (by decide) row366 none (by kernel_check_true) tags366 replay366

private theorem result367 : Row 367 :=
  of_replay 367 (by decide) row367 none (by kernel_check_true) tags367 replay367

def keys21 : List ℕ := [355, 356, 357, 358, 359, 361, 362, 363, 364, 365, 366, 367]

theorem rows21 : Rows keys21 :=
  (cons result355 (cons result356 (cons result357 (cons result358 (cons result359 (cons result361 (cons result362 (cons result363 (cons result364 (cons result365 (cons result366 (cons result367 empty))))))))))))

end Levine.RankThreeLowCharts
