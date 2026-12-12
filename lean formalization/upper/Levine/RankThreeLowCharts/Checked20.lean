import Levine.RankThreeLowCharts.Bridge
import Levine.RankThreeLowCharts.Replay0337
import Levine.RankThreeLowCharts.Replay0338
import Levine.RankThreeLowCharts.Replay0339
import Levine.RankThreeLowCharts.Replay0340
import Levine.RankThreeLowCharts.Replay0344
import Levine.RankThreeLowCharts.Replay0345
import Levine.RankThreeLowCharts.Replay0346
import Levine.RankThreeLowCharts.Replay0347
import Levine.RankThreeLowCharts.Replay0349
import Levine.RankThreeLowCharts.Replay0350
import Levine.RankThreeLowCharts.Replay0353
import Levine.RankThreeLowCharts.Replay0354

namespace Levine.RankThreeLowCharts

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem result337 : Row 337 :=
  of_replay 337 (by decide) row337 (some index337) (by kernel_check_true) tags337 replay337

private theorem result338 : Row 338 :=
  of_replay 338 (by decide) row338 (some index338) (by kernel_check_true) tags338 replay338

private theorem result339 : Row 339 :=
  of_replay 339 (by decide) row339 none (by kernel_check_true) tags339 replay339

private theorem result340 : Row 340 :=
  of_replay 340 (by decide) row340 (some index340) (by kernel_check_true) tags340 replay340

private theorem result344 : Row 344 :=
  of_replay 344 (by decide) row344 none (by kernel_check_true) tags344 replay344

private theorem result345 : Row 345 :=
  of_replay 345 (by decide) row345 none (by kernel_check_true) tags345 replay345

private theorem result346 : Row 346 :=
  of_replay 346 (by decide) row346 none (by kernel_check_true) tags346 replay346

private theorem result347 : Row 347 :=
  of_replay 347 (by decide) row347 none (by kernel_check_true) tags347 replay347

private theorem result349 : Row 349 :=
  of_replay 349 (by decide) row349 (some index349) (by kernel_check_true) tags349 replay349

private theorem result350 : Row 350 :=
  of_replay 350 (by decide) row350 (some index350) (by kernel_check_true) tags350 replay350

private theorem result353 : Row 353 :=
  of_replay 353 (by decide) row353 none (by kernel_check_true) tags353 replay353

private theorem result354 : Row 354 :=
  of_replay 354 (by decide) row354 none (by kernel_check_true) tags354 replay354

def keys20 : List ℕ := [337, 338, 339, 340, 344, 345, 346, 347, 349, 350, 353, 354]

theorem rows20 : Rows keys20 :=
  (cons result337 (cons result338 (cons result339 (cons result340 (cons result344 (cons result345 (cons result346 (cons result347 (cons result349 (cons result350 (cons result353 (cons result354 empty))))))))))))

end Levine.RankThreeLowCharts
