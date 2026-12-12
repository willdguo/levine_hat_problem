import Levine.RankThreeLowCharts.Bridge
import Levine.RankThreeLowCharts.Replay1255
import Levine.RankThreeLowCharts.Replay1257
import Levine.RankThreeLowCharts.Replay1269
import Levine.RankThreeLowCharts.Replay1272
import Levine.RankThreeLowCharts.Replay1281
import Levine.RankThreeLowCharts.Replay1288
import Levine.RankThreeLowCharts.Replay1289
import Levine.RankThreeLowCharts.Replay1292
import Levine.RankThreeLowCharts.Replay1293
import Levine.RankThreeLowCharts.Replay1298
import Levine.RankThreeLowCharts.Replay1304
import Levine.RankThreeLowCharts.Replay1310

namespace Levine.RankThreeLowCharts

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem result1255 : Row 1255 :=
  of_replay 1255 (by decide) row1255 (some index1255) (by kernel_check_true) tags1255 replay1255

private theorem result1257 : Row 1257 :=
  of_replay 1257 (by decide) row1257 (some index1257) (by kernel_check_true) tags1257 replay1257

private theorem result1269 : Row 1269 :=
  of_replay 1269 (by decide) row1269 none (by kernel_check_true) tags1269 replay1269

private theorem result1272 : Row 1272 :=
  of_replay 1272 (by decide) row1272 (some index1272) (by kernel_check_true) tags1272 replay1272

private theorem result1281 : Row 1281 :=
  of_replay 1281 (by decide) row1281 (some index1281) (by kernel_check_true) tags1281 replay1281

private theorem result1288 : Row 1288 :=
  of_replay 1288 (by decide) row1288 (some index1288) (by kernel_check_true) tags1288 replay1288

private theorem result1289 : Row 1289 :=
  of_replay 1289 (by decide) row1289 (some index1289) (by kernel_check_true) tags1289 replay1289

private theorem result1292 : Row 1292 :=
  of_replay 1292 (by decide) row1292 (some index1292) (by kernel_check_true) tags1292 replay1292

private theorem result1293 : Row 1293 :=
  of_replay 1293 (by decide) row1293 (some index1293) (by kernel_check_true) tags1293 replay1293

private theorem result1298 : Row 1298 :=
  of_replay 1298 (by decide) row1298 (some index1298) (by kernel_check_true) tags1298 replay1298

private theorem result1304 : Row 1304 :=
  of_replay 1304 (by decide) row1304 (some index1304) (by kernel_check_true) tags1304 replay1304

private theorem result1310 : Row 1310 :=
  of_replay 1310 (by decide) row1310 (some index1310) (by kernel_check_true) tags1310 replay1310

def keys51 : List ℕ := [1255, 1257, 1269, 1272, 1281, 1288, 1289, 1292, 1293, 1298, 1304, 1310]

theorem rows51 : Rows keys51 :=
  (cons result1255 (cons result1257 (cons result1269 (cons result1272 (cons result1281 (cons result1288 (cons result1289 (cons result1292 (cons result1293 (cons result1298 (cons result1304 (cons result1310 empty))))))))))))

end Levine.RankThreeLowCharts
