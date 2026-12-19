import Levine.RankThreeLowCharts.Unsigned
import Levine.RankThreeLowCharts.Replay1269
import Levine.RankThreeLowCharts.Replay1328
import Levine.RankThreeLowCharts.Replay1342
import Levine.RankThreeLowCharts.Replay1391
import Levine.RankThreeLowCharts.Replay1415
import Levine.RankThreeLowCharts.Replay1447
import Levine.RankThreeLowCharts.Replay1480
import Levine.RankThreeLowCharts.Replay1519
import Levine.RankThreeLowCharts.Replay1521

namespace Levine.RankThreeLowCharts

open MiddleRankIndex SpaceCensus
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem checked1269 : PhysicalChartRanks.Checked (Archive.basis 3 1269) :=
  unsigned 1269 (by decide) row1269 (by kernel_check_true) tags1269 replay1269

theorem checked1328 : PhysicalChartRanks.Checked (Archive.basis 3 1328) :=
  unsigned 1328 (by decide) row1328 (by kernel_check_true) tags1328 replay1328

theorem checked1342 : PhysicalChartRanks.Checked (Archive.basis 3 1342) :=
  unsigned 1342 (by decide) row1342 (by kernel_check_true) tags1342 replay1342

theorem checked1391 : PhysicalChartRanks.Checked (Archive.basis 3 1391) :=
  unsigned 1391 (by decide) row1391 (by kernel_check_true) tags1391 replay1391

theorem checked1415 : PhysicalChartRanks.Checked (Archive.basis 3 1415) :=
  unsigned 1415 (by decide) row1415 (by kernel_check_true) tags1415 replay1415

theorem checked1447 : PhysicalChartRanks.Checked (Archive.basis 3 1447) :=
  unsigned 1447 (by decide) row1447 (by kernel_check_true) tags1447 replay1447

theorem checked1480 : PhysicalChartRanks.Checked (Archive.basis 3 1480) :=
  unsigned 1480 (by decide) row1480 (by kernel_check_true) tags1480 replay1480

theorem checked1519 : PhysicalChartRanks.Checked (Archive.basis 3 1519) :=
  unsigned 1519 (by decide) row1519 (by kernel_check_true) tags1519 replay1519

theorem checked1521 : PhysicalChartRanks.Checked (Archive.basis 3 1521) :=
  unsigned 1521 (by decide) row1521 (by kernel_check_true) tags1521 replay1521

def verifiedUnsigned19 : Verified 3 := Verified.ofList [
  Verified.single checked1269,
  Verified.single checked1328,
  Verified.single checked1342,
  Verified.single checked1391,
  Verified.single checked1415,
  Verified.single checked1447,
  Verified.single checked1480,
  Verified.single checked1519,
  Verified.single checked1521]

end Levine.RankThreeLowCharts
