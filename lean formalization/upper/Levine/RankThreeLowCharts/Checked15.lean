import Levine.RankThreeLowCharts.Bridge
import Levine.RankThreeLowCharts.Replay0264
import Levine.RankThreeLowCharts.Replay0265
import Levine.RankThreeLowCharts.Replay0266
import Levine.RankThreeLowCharts.Replay0267
import Levine.RankThreeLowCharts.Replay0268
import Levine.RankThreeLowCharts.Replay0269
import Levine.RankThreeLowCharts.Replay0270
import Levine.RankThreeLowCharts.Replay0271
import Levine.RankThreeLowCharts.Replay0272
import Levine.RankThreeLowCharts.Replay0274
import Levine.RankThreeLowCharts.Replay0275
import Levine.RankThreeLowCharts.Replay0276

namespace Levine.RankThreeLowCharts

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem result264 : Row 264 :=
  of_replay 264 (by decide) row264 (some index264) (by kernel_check_true) tags264 replay264

private theorem result265 : Row 265 :=
  of_replay 265 (by decide) row265 (some index265) (by kernel_check_true) tags265 replay265

private theorem result266 : Row 266 :=
  of_replay 266 (by decide) row266 (some index266) (by kernel_check_true) tags266 replay266

private theorem result267 : Row 267 :=
  of_replay 267 (by decide) row267 (some index267) (by kernel_check_true) tags267 replay267

private theorem result268 : Row 268 :=
  of_replay 268 (by decide) row268 none (by kernel_check_true) tags268 replay268

private theorem result269 : Row 269 :=
  of_replay 269 (by decide) row269 none (by kernel_check_true) tags269 replay269

private theorem result270 : Row 270 :=
  of_replay 270 (by decide) row270 none (by kernel_check_true) tags270 replay270

private theorem result271 : Row 271 :=
  of_replay 271 (by decide) row271 none (by kernel_check_true) tags271 replay271

private theorem result272 : Row 272 :=
  of_replay 272 (by decide) row272 none (by kernel_check_true) tags272 replay272

private theorem result274 : Row 274 :=
  of_replay 274 (by decide) row274 (some index274) (by kernel_check_true) tags274 replay274

private theorem result275 : Row 275 :=
  of_replay 275 (by decide) row275 (some index275) (by kernel_check_true) tags275 replay275

private theorem result276 : Row 276 :=
  of_replay 276 (by decide) row276 (some index276) (by kernel_check_true) tags276 replay276

def keys15 : List ℕ := [264, 265, 266, 267, 268, 269, 270, 271, 272, 274, 275, 276]

theorem rows15 : Rows keys15 :=
  (cons result264 (cons result265 (cons result266 (cons result267 (cons result268 (cons result269 (cons result270 (cons result271 (cons result272 (cons result274 (cons result275 (cons result276 empty))))))))))))

end Levine.RankThreeLowCharts
