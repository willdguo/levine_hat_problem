import Levine.RankThreeLowCharts.Unsigned
import Levine.RankThreeLowCharts.Replay0689
import Levine.RankThreeLowCharts.Replay0696
import Levine.RankThreeLowCharts.Replay0793
import Levine.RankThreeLowCharts.Replay0794
import Levine.RankThreeLowCharts.Replay0798
import Levine.RankThreeLowCharts.Replay0803
import Levine.RankThreeLowCharts.Replay0804
import Levine.RankThreeLowCharts.Replay0819
import Levine.RankThreeLowCharts.Replay0822
import Levine.RankThreeLowCharts.Replay0824
import Levine.RankThreeLowCharts.Replay0825
import Levine.RankThreeLowCharts.Replay0828

namespace Levine.RankThreeLowCharts

open MiddleRankIndex SpaceCensus
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem checked689 : PhysicalChartRanks.Checked (Archive.basis 3 689) :=
  unsigned 689 (by decide) row689 (by kernel_check_true) tags689 replay689

theorem checked696 : PhysicalChartRanks.Checked (Archive.basis 3 696) :=
  unsigned 696 (by decide) row696 (by kernel_check_true) tags696 replay696

theorem checked793 : PhysicalChartRanks.Checked (Archive.basis 3 793) :=
  unsigned 793 (by decide) row793 (by kernel_check_true) tags793 replay793

theorem checked794 : PhysicalChartRanks.Checked (Archive.basis 3 794) :=
  unsigned 794 (by decide) row794 (by kernel_check_true) tags794 replay794

theorem checked798 : PhysicalChartRanks.Checked (Archive.basis 3 798) :=
  unsigned 798 (by decide) row798 (by kernel_check_true) tags798 replay798

theorem checked803 : PhysicalChartRanks.Checked (Archive.basis 3 803) :=
  unsigned 803 (by decide) row803 (by kernel_check_true) tags803 replay803

theorem checked804 : PhysicalChartRanks.Checked (Archive.basis 3 804) :=
  unsigned 804 (by decide) row804 (by kernel_check_true) tags804 replay804

theorem checked819 : PhysicalChartRanks.Checked (Archive.basis 3 819) :=
  unsigned 819 (by decide) row819 (by kernel_check_true) tags819 replay819

theorem checked822 : PhysicalChartRanks.Checked (Archive.basis 3 822) :=
  unsigned 822 (by decide) row822 (by kernel_check_true) tags822 replay822

theorem checked824 : PhysicalChartRanks.Checked (Archive.basis 3 824) :=
  unsigned 824 (by decide) row824 (by kernel_check_true) tags824 replay824

theorem checked825 : PhysicalChartRanks.Checked (Archive.basis 3 825) :=
  unsigned 825 (by decide) row825 (by kernel_check_true) tags825 replay825

theorem checked828 : PhysicalChartRanks.Checked (Archive.basis 3 828) :=
  unsigned 828 (by decide) row828 (by kernel_check_true) tags828 replay828

def verifiedUnsigned15 : Verified 3 := Verified.ofList [
  Verified.single checked689,
  Verified.single checked696,
  Verified.single checked793,
  Verified.single checked794,
  Verified.single checked798,
  Verified.single checked803,
  Verified.single checked804,
  Verified.single checked819,
  Verified.single checked822,
  Verified.single checked824,
  Verified.single checked825,
  Verified.single checked828]

end Levine.RankThreeLowCharts
