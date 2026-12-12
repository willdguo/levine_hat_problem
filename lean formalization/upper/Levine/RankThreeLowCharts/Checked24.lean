import Levine.RankThreeLowCharts.Bridge
import Levine.RankThreeLowCharts.Replay0399
import Levine.RankThreeLowCharts.Replay0402
import Levine.RankThreeLowCharts.Replay0403
import Levine.RankThreeLowCharts.Replay0404
import Levine.RankThreeLowCharts.Replay0405
import Levine.RankThreeLowCharts.Replay0406
import Levine.RankThreeLowCharts.Replay0410
import Levine.RankThreeLowCharts.Replay0411
import Levine.RankThreeLowCharts.Replay0412
import Levine.RankThreeLowCharts.Replay0413
import Levine.RankThreeLowCharts.Replay0414
import Levine.RankThreeLowCharts.Replay0420

namespace Levine.RankThreeLowCharts

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem result399 : Row 399 :=
  of_replay 399 (by decide) row399 (some index399) (by kernel_check_true) tags399 replay399

private theorem result402 : Row 402 :=
  of_replay 402 (by decide) row402 (some index402) (by kernel_check_true) tags402 replay402

private theorem result403 : Row 403 :=
  of_replay 403 (by decide) row403 (some index403) (by kernel_check_true) tags403 replay403

private theorem result404 : Row 404 :=
  of_replay 404 (by decide) row404 none (by kernel_check_true) tags404 replay404

private theorem result405 : Row 405 :=
  of_replay 405 (by decide) row405 (some index405) (by kernel_check_true) tags405 replay405

private theorem result406 : Row 406 :=
  of_replay 406 (by decide) row406 (some index406) (by kernel_check_true) tags406 replay406

private theorem result410 : Row 410 :=
  of_replay 410 (by decide) row410 none (by kernel_check_true) tags410 replay410

private theorem result411 : Row 411 :=
  of_replay 411 (by decide) row411 none (by kernel_check_true) tags411 replay411

private theorem result412 : Row 412 :=
  of_replay 412 (by decide) row412 none (by kernel_check_true) tags412 replay412

private theorem result413 : Row 413 :=
  of_replay 413 (by decide) row413 none (by kernel_check_true) tags413 replay413

private theorem result414 : Row 414 :=
  of_replay 414 (by decide) row414 (some index414) (by kernel_check_true) tags414 replay414

private theorem result420 : Row 420 :=
  of_replay 420 (by decide) row420 none (by kernel_check_true) tags420 replay420

def keys24 : List ℕ := [399, 402, 403, 404, 405, 406, 410, 411, 412, 413, 414, 420]

theorem rows24 : Rows keys24 :=
  (cons result399 (cons result402 (cons result403 (cons result404 (cons result405 (cons result406 (cons result410 (cons result411 (cons result412 (cons result413 (cons result414 (cons result420 empty))))))))))))

end Levine.RankThreeLowCharts
