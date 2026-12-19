import Levine.RankThreeLowCharts.Unsigned
import Levine.RankThreeLowCharts.Replay0452
import Levine.RankThreeLowCharts.Replay0461
import Levine.RankThreeLowCharts.Replay0464
import Levine.RankThreeLowCharts.Replay0474
import Levine.RankThreeLowCharts.Replay0477
import Levine.RankThreeLowCharts.Replay0491
import Levine.RankThreeLowCharts.Replay0505
import Levine.RankThreeLowCharts.Replay0508
import Levine.RankThreeLowCharts.Replay0511
import Levine.RankThreeLowCharts.Replay0517
import Levine.RankThreeLowCharts.Replay0527
import Levine.RankThreeLowCharts.Replay0529

namespace Levine.RankThreeLowCharts

open MiddleRankIndex SpaceCensus
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem checked452 : PhysicalChartRanks.Checked (Archive.basis 3 452) :=
  unsigned 452 (by decide) row452 (by kernel_check_true) tags452 replay452

theorem checked461 : PhysicalChartRanks.Checked (Archive.basis 3 461) :=
  unsigned 461 (by decide) row461 (by kernel_check_true) tags461 replay461

theorem checked464 : PhysicalChartRanks.Checked (Archive.basis 3 464) :=
  unsigned 464 (by decide) row464 (by kernel_check_true) tags464 replay464

theorem checked474 : PhysicalChartRanks.Checked (Archive.basis 3 474) :=
  unsigned 474 (by decide) row474 (by kernel_check_true) tags474 replay474

theorem checked477 : PhysicalChartRanks.Checked (Archive.basis 3 477) :=
  unsigned 477 (by decide) row477 (by kernel_check_true) tags477 replay477

theorem checked491 : PhysicalChartRanks.Checked (Archive.basis 3 491) :=
  unsigned 491 (by decide) row491 (by kernel_check_true) tags491 replay491

theorem checked505 : PhysicalChartRanks.Checked (Archive.basis 3 505) :=
  unsigned 505 (by decide) row505 (by kernel_check_true) tags505 replay505

theorem checked508 : PhysicalChartRanks.Checked (Archive.basis 3 508) :=
  unsigned 508 (by decide) row508 (by kernel_check_true) tags508 replay508

theorem checked511 : PhysicalChartRanks.Checked (Archive.basis 3 511) :=
  unsigned 511 (by decide) row511 (by kernel_check_true) tags511 replay511

theorem checked517 : PhysicalChartRanks.Checked (Archive.basis 3 517) :=
  unsigned 517 (by decide) row517 (by kernel_check_true) tags517 replay517

theorem checked527 : PhysicalChartRanks.Checked (Archive.basis 3 527) :=
  unsigned 527 (by decide) row527 (by kernel_check_true) tags527 replay527

theorem checked529 : PhysicalChartRanks.Checked (Archive.basis 3 529) :=
  unsigned 529 (by decide) row529 (by kernel_check_true) tags529 replay529

def verifiedUnsigned12 : Verified 3 := Verified.ofList [
  Verified.single checked452,
  Verified.single checked461,
  Verified.single checked464,
  Verified.single checked474,
  Verified.single checked477,
  Verified.single checked491,
  Verified.single checked505,
  Verified.single checked508,
  Verified.single checked511,
  Verified.single checked517,
  Verified.single checked527,
  Verified.single checked529]

end Levine.RankThreeLowCharts
