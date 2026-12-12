import Levine.RankThreeLowCharts.Bridge
import Levine.RankThreeLowCharts.Replay1385
import Levine.RankThreeLowCharts.Replay1391
import Levine.RankThreeLowCharts.Replay1405
import Levine.RankThreeLowCharts.Replay1410
import Levine.RankThreeLowCharts.Replay1415
import Levine.RankThreeLowCharts.Replay1447
import Levine.RankThreeLowCharts.Replay1470
import Levine.RankThreeLowCharts.Replay1471
import Levine.RankThreeLowCharts.Replay1472
import Levine.RankThreeLowCharts.Replay1475
import Levine.RankThreeLowCharts.Replay1478
import Levine.RankThreeLowCharts.Replay1479

namespace Levine.RankThreeLowCharts

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem result1385 : Row 1385 :=
  of_replay 1385 (by decide) row1385 (some index1385) (by kernel_check_true) tags1385 replay1385

private theorem result1391 : Row 1391 :=
  of_replay 1391 (by decide) row1391 none (by kernel_check_true) tags1391 replay1391

private theorem result1405 : Row 1405 :=
  of_replay 1405 (by decide) row1405 (some index1405) (by kernel_check_true) tags1405 replay1405

private theorem result1410 : Row 1410 :=
  of_replay 1410 (by decide) row1410 (some index1410) (by kernel_check_true) tags1410 replay1410

private theorem result1415 : Row 1415 :=
  of_replay 1415 (by decide) row1415 none (by kernel_check_true) tags1415 replay1415

private theorem result1447 : Row 1447 :=
  of_replay 1447 (by decide) row1447 none (by kernel_check_true) tags1447 replay1447

private theorem result1470 : Row 1470 :=
  of_replay 1470 (by decide) row1470 (some index1470) (by kernel_check_true) tags1470 replay1470

private theorem result1471 : Row 1471 :=
  of_replay 1471 (by decide) row1471 (some index1471) (by kernel_check_true) tags1471 replay1471

private theorem result1472 : Row 1472 :=
  of_replay 1472 (by decide) row1472 (some index1472) (by kernel_check_true) tags1472 replay1472

private theorem result1475 : Row 1475 :=
  of_replay 1475 (by decide) row1475 (some index1475) (by kernel_check_true) tags1475 replay1475

private theorem result1478 : Row 1478 :=
  of_replay 1478 (by decide) row1478 (some index1478) (by kernel_check_true) tags1478 replay1478

private theorem result1479 : Row 1479 :=
  of_replay 1479 (by decide) row1479 (some index1479) (by kernel_check_true) tags1479 replay1479

def keys53 : List ℕ := [1385, 1391, 1405, 1410, 1415, 1447, 1470, 1471, 1472, 1475, 1478, 1479]

theorem rows53 : Rows keys53 :=
  (cons result1385 (cons result1391 (cons result1405 (cons result1410 (cons result1415 (cons result1447 (cons result1470 (cons result1471 (cons result1472 (cons result1475 (cons result1478 (cons result1479 empty))))))))))))

end Levine.RankThreeLowCharts
