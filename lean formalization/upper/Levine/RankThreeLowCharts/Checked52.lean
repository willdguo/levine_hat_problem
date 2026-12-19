import Levine.RankThreeLowCharts.Insert
import Levine.RankThreeLowCharts.Replay1313
import Levine.RankThreeLowCharts.Replay1323
import Levine.RankThreeLowCharts.Replay1325
import Levine.RankThreeLowCharts.Replay1326
import Levine.RankThreeLowCharts.Replay1327
import Levine.RankThreeLowCharts.Replay1328
import Levine.RankThreeLowCharts.Replay1331
import Levine.RankThreeLowCharts.Replay1337
import Levine.RankThreeLowCharts.Replay1342
import Levine.RankThreeLowCharts.Replay1349
import Levine.RankThreeLowCharts.Replay1373
import Levine.RankThreeLowCharts.Replay1375

namespace Levine.RankThreeLowCharts

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem result1313 : Row 1313 :=
  of_insert 1313 (by decide) row1313 index1313 (by kernel_check_true) tags1313 replay1313

private theorem result1323 : Row 1323 :=
  of_insert 1323 (by decide) row1323 index1323 (by kernel_check_true) tags1323 replay1323

private theorem result1325 : Row 1325 :=
  of_insert 1325 (by decide) row1325 index1325 (by kernel_check_true) tags1325 replay1325

private theorem result1326 : Row 1326 :=
  of_insert 1326 (by decide) row1326 index1326 (by kernel_check_true) tags1326 replay1326

private theorem result1327 : Row 1327 :=
  of_insert 1327 (by decide) row1327 index1327 (by kernel_check_true) tags1327 replay1327

private theorem result1328 : Row 1328 :=
  of_replay 1328 (by decide) row1328 none (by kernel_check_true) tags1328 replay1328

private theorem result1331 : Row 1331 :=
  of_insert 1331 (by decide) row1331 index1331 (by kernel_check_true) tags1331 replay1331

private theorem result1337 : Row 1337 :=
  of_insert 1337 (by decide) row1337 index1337 (by kernel_check_true) tags1337 replay1337

private theorem result1342 : Row 1342 :=
  of_replay 1342 (by decide) row1342 none (by kernel_check_true) tags1342 replay1342

private theorem result1349 : Row 1349 :=
  of_insert 1349 (by decide) row1349 index1349 (by kernel_check_true) tags1349 replay1349

private theorem result1373 : Row 1373 :=
  of_insert 1373 (by decide) row1373 index1373 (by kernel_check_true) tags1373 replay1373

private theorem result1375 : Row 1375 :=
  of_insert 1375 (by decide) row1375 index1375 (by kernel_check_true) tags1375 replay1375

def keys52 : List ℕ := [1313, 1323, 1325, 1326, 1327, 1328, 1331, 1337, 1342, 1349, 1373, 1375]

theorem rows52 : Rows keys52 :=
  (cons result1313 (cons result1323 (cons result1325 (cons result1326 (cons result1327 (cons result1328 (cons result1331 (cons result1337 (cons result1342 (cons result1349 (cons result1373 (cons result1375 empty))))))))))))

end Levine.RankThreeLowCharts
