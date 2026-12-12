import Levine.RankThreeLowCharts.Bridge
import Levine.RankThreeLowCharts.Replay0294
import Levine.RankThreeLowCharts.Replay0295
import Levine.RankThreeLowCharts.Replay0296
import Levine.RankThreeLowCharts.Replay0297
import Levine.RankThreeLowCharts.Replay0299
import Levine.RankThreeLowCharts.Replay0300
import Levine.RankThreeLowCharts.Replay0301
import Levine.RankThreeLowCharts.Replay0302
import Levine.RankThreeLowCharts.Replay0303
import Levine.RankThreeLowCharts.Replay0304
import Levine.RankThreeLowCharts.Replay0305
import Levine.RankThreeLowCharts.Replay0306

namespace Levine.RankThreeLowCharts

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem result294 : Row 294 :=
  of_replay 294 (by decide) row294 none (by kernel_check_true) tags294 replay294

private theorem result295 : Row 295 :=
  of_replay 295 (by decide) row295 none (by kernel_check_true) tags295 replay295

private theorem result296 : Row 296 :=
  of_replay 296 (by decide) row296 (some index296) (by kernel_check_true) tags296 replay296

private theorem result297 : Row 297 :=
  of_replay 297 (by decide) row297 none (by kernel_check_true) tags297 replay297

private theorem result299 : Row 299 :=
  of_replay 299 (by decide) row299 none (by kernel_check_true) tags299 replay299

private theorem result300 : Row 300 :=
  of_replay 300 (by decide) row300 (some index300) (by kernel_check_true) tags300 replay300

private theorem result301 : Row 301 :=
  of_replay 301 (by decide) row301 (some index301) (by kernel_check_true) tags301 replay301

private theorem result302 : Row 302 :=
  of_replay 302 (by decide) row302 none (by kernel_check_true) tags302 replay302

private theorem result303 : Row 303 :=
  of_replay 303 (by decide) row303 none (by kernel_check_true) tags303 replay303

private theorem result304 : Row 304 :=
  of_replay 304 (by decide) row304 (some index304) (by kernel_check_true) tags304 replay304

private theorem result305 : Row 305 :=
  of_replay 305 (by decide) row305 (some index305) (by kernel_check_true) tags305 replay305

private theorem result306 : Row 306 :=
  of_replay 306 (by decide) row306 (some index306) (by kernel_check_true) tags306 replay306

def keys17 : List ℕ := [294, 295, 296, 297, 299, 300, 301, 302, 303, 304, 305, 306]

theorem rows17 : Rows keys17 :=
  (cons result294 (cons result295 (cons result296 (cons result297 (cons result299 (cons result300 (cons result301 (cons result302 (cons result303 (cons result304 (cons result305 (cons result306 empty))))))))))))

end Levine.RankThreeLowCharts
