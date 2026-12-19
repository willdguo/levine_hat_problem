import Levine.RankThreeLowCharts.Unsigned
import Levine.RankThreeLowCharts.Replay0345
import Levine.RankThreeLowCharts.Replay0346
import Levine.RankThreeLowCharts.Replay0347
import Levine.RankThreeLowCharts.Replay0353
import Levine.RankThreeLowCharts.Replay0354
import Levine.RankThreeLowCharts.Replay0355
import Levine.RankThreeLowCharts.Replay0356
import Levine.RankThreeLowCharts.Replay0357
import Levine.RankThreeLowCharts.Replay0361
import Levine.RankThreeLowCharts.Replay0362
import Levine.RankThreeLowCharts.Replay0363
import Levine.RankThreeLowCharts.Replay0366

namespace Levine.RankThreeLowCharts

open MiddleRankIndex SpaceCensus
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem checked345 : PhysicalChartRanks.Checked (Archive.basis 3 345) :=
  unsigned 345 (by decide) row345 (by kernel_check_true) tags345 replay345

theorem checked346 : PhysicalChartRanks.Checked (Archive.basis 3 346) :=
  unsigned 346 (by decide) row346 (by kernel_check_true) tags346 replay346

theorem checked347 : PhysicalChartRanks.Checked (Archive.basis 3 347) :=
  unsigned 347 (by decide) row347 (by kernel_check_true) tags347 replay347

theorem checked353 : PhysicalChartRanks.Checked (Archive.basis 3 353) :=
  unsigned 353 (by decide) row353 (by kernel_check_true) tags353 replay353

theorem checked354 : PhysicalChartRanks.Checked (Archive.basis 3 354) :=
  unsigned 354 (by decide) row354 (by kernel_check_true) tags354 replay354

theorem checked355 : PhysicalChartRanks.Checked (Archive.basis 3 355) :=
  unsigned 355 (by decide) row355 (by kernel_check_true) tags355 replay355

theorem checked356 : PhysicalChartRanks.Checked (Archive.basis 3 356) :=
  unsigned 356 (by decide) row356 (by kernel_check_true) tags356 replay356

theorem checked357 : PhysicalChartRanks.Checked (Archive.basis 3 357) :=
  unsigned 357 (by decide) row357 (by kernel_check_true) tags357 replay357

theorem checked361 : PhysicalChartRanks.Checked (Archive.basis 3 361) :=
  unsigned 361 (by decide) row361 (by kernel_check_true) tags361 replay361

theorem checked362 : PhysicalChartRanks.Checked (Archive.basis 3 362) :=
  unsigned 362 (by decide) row362 (by kernel_check_true) tags362 replay362

theorem checked363 : PhysicalChartRanks.Checked (Archive.basis 3 363) :=
  unsigned 363 (by decide) row363 (by kernel_check_true) tags363 replay363

theorem checked366 : PhysicalChartRanks.Checked (Archive.basis 3 366) :=
  unsigned 366 (by decide) row366 (by kernel_check_true) tags366 replay366

def verifiedUnsigned09 : Verified 3 := Verified.ofList [
  Verified.single checked345,
  Verified.single checked346,
  Verified.single checked347,
  Verified.single checked353,
  Verified.single checked354,
  Verified.single checked355,
  Verified.single checked356,
  Verified.single checked357,
  Verified.single checked361,
  Verified.single checked362,
  Verified.single checked363,
  Verified.single checked366]

end Levine.RankThreeLowCharts
