import Levine.RankThreeLowCharts.Unsigned
import Levine.RankThreeLowCharts.Replay0367
import Levine.RankThreeLowCharts.Replay0378
import Levine.RankThreeLowCharts.Replay0380
import Levine.RankThreeLowCharts.Replay0381
import Levine.RankThreeLowCharts.Replay0382
import Levine.RankThreeLowCharts.Replay0383
import Levine.RankThreeLowCharts.Replay0384
import Levine.RankThreeLowCharts.Replay0387
import Levine.RankThreeLowCharts.Replay0388
import Levine.RankThreeLowCharts.Replay0389
import Levine.RankThreeLowCharts.Replay0390
import Levine.RankThreeLowCharts.Replay0404

namespace Levine.RankThreeLowCharts

open MiddleRankIndex SpaceCensus
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem checked367 : PhysicalChartRanks.Checked (Archive.basis 3 367) :=
  unsigned 367 (by decide) row367 (by kernel_check_true) tags367 replay367

theorem checked378 : PhysicalChartRanks.Checked (Archive.basis 3 378) :=
  unsigned 378 (by decide) row378 (by kernel_check_true) tags378 replay378

theorem checked380 : PhysicalChartRanks.Checked (Archive.basis 3 380) :=
  unsigned 380 (by decide) row380 (by kernel_check_true) tags380 replay380

theorem checked381 : PhysicalChartRanks.Checked (Archive.basis 3 381) :=
  unsigned 381 (by decide) row381 (by kernel_check_true) tags381 replay381

theorem checked382 : PhysicalChartRanks.Checked (Archive.basis 3 382) :=
  unsigned 382 (by decide) row382 (by kernel_check_true) tags382 replay382

theorem checked383 : PhysicalChartRanks.Checked (Archive.basis 3 383) :=
  unsigned 383 (by decide) row383 (by kernel_check_true) tags383 replay383

theorem checked384 : PhysicalChartRanks.Checked (Archive.basis 3 384) :=
  unsigned 384 (by decide) row384 (by kernel_check_true) tags384 replay384

theorem checked387 : PhysicalChartRanks.Checked (Archive.basis 3 387) :=
  unsigned 387 (by decide) row387 (by kernel_check_true) tags387 replay387

theorem checked388 : PhysicalChartRanks.Checked (Archive.basis 3 388) :=
  unsigned 388 (by decide) row388 (by kernel_check_true) tags388 replay388

theorem checked389 : PhysicalChartRanks.Checked (Archive.basis 3 389) :=
  unsigned 389 (by decide) row389 (by kernel_check_true) tags389 replay389

theorem checked390 : PhysicalChartRanks.Checked (Archive.basis 3 390) :=
  unsigned 390 (by decide) row390 (by kernel_check_true) tags390 replay390

theorem checked404 : PhysicalChartRanks.Checked (Archive.basis 3 404) :=
  unsigned 404 (by decide) row404 (by kernel_check_true) tags404 replay404

def verifiedUnsigned10 : Verified 3 := Verified.ofList [
  Verified.single checked367,
  Verified.single checked378,
  Verified.single checked380,
  Verified.single checked381,
  Verified.single checked382,
  Verified.single checked383,
  Verified.single checked384,
  Verified.single checked387,
  Verified.single checked388,
  Verified.single checked389,
  Verified.single checked390,
  Verified.single checked404]

end Levine.RankThreeLowCharts
