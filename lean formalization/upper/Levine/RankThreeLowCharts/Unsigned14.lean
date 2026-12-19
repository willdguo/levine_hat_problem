import Levine.RankThreeLowCharts.Unsigned
import Levine.RankThreeLowCharts.Replay0604
import Levine.RankThreeLowCharts.Replay0605
import Levine.RankThreeLowCharts.Replay0607
import Levine.RankThreeLowCharts.Replay0608
import Levine.RankThreeLowCharts.Replay0614
import Levine.RankThreeLowCharts.Replay0628
import Levine.RankThreeLowCharts.Replay0635
import Levine.RankThreeLowCharts.Replay0638
import Levine.RankThreeLowCharts.Replay0644
import Levine.RankThreeLowCharts.Replay0646
import Levine.RankThreeLowCharts.Replay0650
import Levine.RankThreeLowCharts.Replay0668

namespace Levine.RankThreeLowCharts

open MiddleRankIndex SpaceCensus
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem checked604 : PhysicalChartRanks.Checked (Archive.basis 3 604) :=
  unsigned 604 (by decide) row604 (by kernel_check_true) tags604 replay604

theorem checked605 : PhysicalChartRanks.Checked (Archive.basis 3 605) :=
  unsigned 605 (by decide) row605 (by kernel_check_true) tags605 replay605

theorem checked607 : PhysicalChartRanks.Checked (Archive.basis 3 607) :=
  unsigned 607 (by decide) row607 (by kernel_check_true) tags607 replay607

theorem checked608 : PhysicalChartRanks.Checked (Archive.basis 3 608) :=
  unsigned 608 (by decide) row608 (by kernel_check_true) tags608 replay608

theorem checked614 : PhysicalChartRanks.Checked (Archive.basis 3 614) :=
  unsigned 614 (by decide) row614 (by kernel_check_true) tags614 replay614

theorem checked628 : PhysicalChartRanks.Checked (Archive.basis 3 628) :=
  unsigned 628 (by decide) row628 (by kernel_check_true) tags628 replay628

theorem checked635 : PhysicalChartRanks.Checked (Archive.basis 3 635) :=
  unsigned 635 (by decide) row635 (by kernel_check_true) tags635 replay635

theorem checked638 : PhysicalChartRanks.Checked (Archive.basis 3 638) :=
  unsigned 638 (by decide) row638 (by kernel_check_true) tags638 replay638

theorem checked644 : PhysicalChartRanks.Checked (Archive.basis 3 644) :=
  unsigned 644 (by decide) row644 (by kernel_check_true) tags644 replay644

theorem checked646 : PhysicalChartRanks.Checked (Archive.basis 3 646) :=
  unsigned 646 (by decide) row646 (by kernel_check_true) tags646 replay646

theorem checked650 : PhysicalChartRanks.Checked (Archive.basis 3 650) :=
  unsigned 650 (by decide) row650 (by kernel_check_true) tags650 replay650

theorem checked668 : PhysicalChartRanks.Checked (Archive.basis 3 668) :=
  unsigned 668 (by decide) row668 (by kernel_check_true) tags668 replay668

def verifiedUnsigned14 : Verified 3 := Verified.ofList [
  Verified.single checked604,
  Verified.single checked605,
  Verified.single checked607,
  Verified.single checked608,
  Verified.single checked614,
  Verified.single checked628,
  Verified.single checked635,
  Verified.single checked638,
  Verified.single checked644,
  Verified.single checked646,
  Verified.single checked650,
  Verified.single checked668]

end Levine.RankThreeLowCharts
