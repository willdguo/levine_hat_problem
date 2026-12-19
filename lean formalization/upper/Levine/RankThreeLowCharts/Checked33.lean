import Levine.RankThreeLowCharts.Insert
import Levine.RankThreeLowCharts.Replay0562
import Levine.RankThreeLowCharts.Replay0563
import Levine.RankThreeLowCharts.Replay0564
import Levine.RankThreeLowCharts.Replay0565
import Levine.RankThreeLowCharts.Replay0567
import Levine.RankThreeLowCharts.Replay0568
import Levine.RankThreeLowCharts.Replay0569
import Levine.RankThreeLowCharts.Replay0571
import Levine.RankThreeLowCharts.Replay0572
import Levine.RankThreeLowCharts.Replay0575
import Levine.RankThreeLowCharts.Replay0576
import Levine.RankThreeLowCharts.Replay0577

namespace Levine.RankThreeLowCharts

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem result562 : Row 562 :=
  of_insert 562 (by decide) row562 index562 (by kernel_check_true) tags562 replay562

private theorem result563 : Row 563 :=
  of_insert 563 (by decide) row563 index563 (by kernel_check_true) tags563 replay563

private theorem result564 : Row 564 :=
  of_replay 564 (by decide) row564 none (by kernel_check_true) tags564 replay564

private theorem result565 : Row 565 :=
  of_insert 565 (by decide) row565 index565 (by kernel_check_true) tags565 replay565

private theorem result567 : Row 567 :=
  of_replay 567 (by decide) row567 none (by kernel_check_true) tags567 replay567

private theorem result568 : Row 568 :=
  of_insert 568 (by decide) row568 index568 (by kernel_check_true) tags568 replay568

private theorem result569 : Row 569 :=
  of_insert 569 (by decide) row569 index569 (by kernel_check_true) tags569 replay569

private theorem result571 : Row 571 :=
  of_insert 571 (by decide) row571 index571 (by kernel_check_true) tags571 replay571

private theorem result572 : Row 572 :=
  of_insert 572 (by decide) row572 index572 (by kernel_check_true) tags572 replay572

private theorem result575 : Row 575 :=
  of_insert 575 (by decide) row575 index575 (by kernel_check_true) tags575 replay575

private theorem result576 : Row 576 :=
  of_insert 576 (by decide) row576 index576 (by kernel_check_true) tags576 replay576

private theorem result577 : Row 577 :=
  of_insert 577 (by decide) row577 index577 (by kernel_check_true) tags577 replay577

def keys33 : List ℕ := [562, 563, 564, 565, 567, 568, 569, 571, 572, 575, 576, 577]

theorem rows33 : Rows keys33 :=
  (cons result562 (cons result563 (cons result564 (cons result565 (cons result567 (cons result568 (cons result569 (cons result571 (cons result572 (cons result575 (cons result576 (cons result577 empty))))))))))))

end Levine.RankThreeLowCharts
