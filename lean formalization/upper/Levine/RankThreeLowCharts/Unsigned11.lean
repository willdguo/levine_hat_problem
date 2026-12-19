import Levine.RankThreeLowCharts.Unsigned
import Levine.RankThreeLowCharts.Replay0410
import Levine.RankThreeLowCharts.Replay0411
import Levine.RankThreeLowCharts.Replay0412
import Levine.RankThreeLowCharts.Replay0413
import Levine.RankThreeLowCharts.Replay0420
import Levine.RankThreeLowCharts.Replay0421
import Levine.RankThreeLowCharts.Replay0422
import Levine.RankThreeLowCharts.Replay0423
import Levine.RankThreeLowCharts.Replay0427
import Levine.RankThreeLowCharts.Replay0430
import Levine.RankThreeLowCharts.Replay0444
import Levine.RankThreeLowCharts.Replay0446

namespace Levine.RankThreeLowCharts

open MiddleRankIndex SpaceCensus
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem checked410 : PhysicalChartRanks.Checked (Archive.basis 3 410) :=
  unsigned 410 (by decide) row410 (by kernel_check_true) tags410 replay410

theorem checked411 : PhysicalChartRanks.Checked (Archive.basis 3 411) :=
  unsigned 411 (by decide) row411 (by kernel_check_true) tags411 replay411

theorem checked412 : PhysicalChartRanks.Checked (Archive.basis 3 412) :=
  unsigned 412 (by decide) row412 (by kernel_check_true) tags412 replay412

theorem checked413 : PhysicalChartRanks.Checked (Archive.basis 3 413) :=
  unsigned 413 (by decide) row413 (by kernel_check_true) tags413 replay413

theorem checked420 : PhysicalChartRanks.Checked (Archive.basis 3 420) :=
  unsigned 420 (by decide) row420 (by kernel_check_true) tags420 replay420

theorem checked421 : PhysicalChartRanks.Checked (Archive.basis 3 421) :=
  unsigned 421 (by decide) row421 (by kernel_check_true) tags421 replay421

theorem checked422 : PhysicalChartRanks.Checked (Archive.basis 3 422) :=
  unsigned 422 (by decide) row422 (by kernel_check_true) tags422 replay422

theorem checked423 : PhysicalChartRanks.Checked (Archive.basis 3 423) :=
  unsigned 423 (by decide) row423 (by kernel_check_true) tags423 replay423

theorem checked427 : PhysicalChartRanks.Checked (Archive.basis 3 427) :=
  unsigned 427 (by decide) row427 (by kernel_check_true) tags427 replay427

theorem checked430 : PhysicalChartRanks.Checked (Archive.basis 3 430) :=
  unsigned 430 (by decide) row430 (by kernel_check_true) tags430 replay430

theorem checked444 : PhysicalChartRanks.Checked (Archive.basis 3 444) :=
  unsigned 444 (by decide) row444 (by kernel_check_true) tags444 replay444

theorem checked446 : PhysicalChartRanks.Checked (Archive.basis 3 446) :=
  unsigned 446 (by decide) row446 (by kernel_check_true) tags446 replay446

def verifiedUnsigned11 : Verified 3 := Verified.ofList [
  Verified.single checked410,
  Verified.single checked411,
  Verified.single checked412,
  Verified.single checked413,
  Verified.single checked420,
  Verified.single checked421,
  Verified.single checked422,
  Verified.single checked423,
  Verified.single checked427,
  Verified.single checked430,
  Verified.single checked444,
  Verified.single checked446]

end Levine.RankThreeLowCharts
