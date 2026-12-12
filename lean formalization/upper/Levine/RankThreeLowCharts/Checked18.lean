import Levine.RankThreeLowCharts.Bridge
import Levine.RankThreeLowCharts.Replay0307
import Levine.RankThreeLowCharts.Replay0308
import Levine.RankThreeLowCharts.Replay0309
import Levine.RankThreeLowCharts.Replay0310
import Levine.RankThreeLowCharts.Replay0311
import Levine.RankThreeLowCharts.Replay0312
import Levine.RankThreeLowCharts.Replay0313
import Levine.RankThreeLowCharts.Replay0314
import Levine.RankThreeLowCharts.Replay0315
import Levine.RankThreeLowCharts.Replay0316
import Levine.RankThreeLowCharts.Replay0317
import Levine.RankThreeLowCharts.Replay0318

namespace Levine.RankThreeLowCharts

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem result307 : Row 307 :=
  of_replay 307 (by decide) row307 (some index307) (by kernel_check_true) tags307 replay307

private theorem result308 : Row 308 :=
  of_replay 308 (by decide) row308 (some index308) (by kernel_check_true) tags308 replay308

private theorem result309 : Row 309 :=
  of_replay 309 (by decide) row309 (some index309) (by kernel_check_true) tags309 replay309

private theorem result310 : Row 310 :=
  of_replay 310 (by decide) row310 (some index310) (by kernel_check_true) tags310 replay310

private theorem result311 : Row 311 :=
  of_replay 311 (by decide) row311 (some index311) (by kernel_check_true) tags311 replay311

private theorem result312 : Row 312 :=
  of_replay 312 (by decide) row312 (some index312) (by kernel_check_true) tags312 replay312

private theorem result313 : Row 313 :=
  of_replay 313 (by decide) row313 (some index313) (by kernel_check_true) tags313 replay313

private theorem result314 : Row 314 :=
  of_replay 314 (by decide) row314 none (by kernel_check_true) tags314 replay314

private theorem result315 : Row 315 :=
  of_replay 315 (by decide) row315 none (by kernel_check_true) tags315 replay315

private theorem result316 : Row 316 :=
  of_replay 316 (by decide) row316 none (by kernel_check_true) tags316 replay316

private theorem result317 : Row 317 :=
  of_replay 317 (by decide) row317 none (by kernel_check_true) tags317 replay317

private theorem result318 : Row 318 :=
  of_replay 318 (by decide) row318 none (by kernel_check_true) tags318 replay318

def keys18 : List ℕ := [307, 308, 309, 310, 311, 312, 313, 314, 315, 316, 317, 318]

theorem rows18 : Rows keys18 :=
  (cons result307 (cons result308 (cons result309 (cons result310 (cons result311 (cons result312 (cons result313 (cons result314 (cons result315 (cons result316 (cons result317 (cons result318 empty))))))))))))

end Levine.RankThreeLowCharts
