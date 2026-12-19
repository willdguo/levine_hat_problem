import Levine.RankThreeLowCharts.Unsigned
import Levine.RankThreeLowCharts.Replay0066
import Levine.RankThreeLowCharts.Replay0068
import Levine.RankThreeLowCharts.Replay0069
import Levine.RankThreeLowCharts.Replay0074
import Levine.RankThreeLowCharts.Replay0076
import Levine.RankThreeLowCharts.Replay0086
import Levine.RankThreeLowCharts.Replay0092
import Levine.RankThreeLowCharts.Replay0093
import Levine.RankThreeLowCharts.Replay0094
import Levine.RankThreeLowCharts.Replay0098
import Levine.RankThreeLowCharts.Replay0101
import Levine.RankThreeLowCharts.Replay0102

namespace Levine.RankThreeLowCharts

open MiddleRankIndex SpaceCensus
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem checked66 : PhysicalChartRanks.Checked (Archive.basis 3 66) :=
  unsigned 66 (by decide) row66 (by kernel_check_true) tags66 replay66

theorem checked68 : PhysicalChartRanks.Checked (Archive.basis 3 68) :=
  unsigned 68 (by decide) row68 (by kernel_check_true) tags68 replay68

theorem checked69 : PhysicalChartRanks.Checked (Archive.basis 3 69) :=
  unsigned 69 (by decide) row69 (by kernel_check_true) tags69 replay69

theorem checked74 : PhysicalChartRanks.Checked (Archive.basis 3 74) :=
  unsigned 74 (by decide) row74 (by kernel_check_true) tags74 replay74

theorem checked76 : PhysicalChartRanks.Checked (Archive.basis 3 76) :=
  unsigned 76 (by decide) row76 (by kernel_check_true) tags76 replay76

theorem checked86 : PhysicalChartRanks.Checked (Archive.basis 3 86) :=
  unsigned 86 (by decide) row86 (by kernel_check_true) tags86 replay86

theorem checked92 : PhysicalChartRanks.Checked (Archive.basis 3 92) :=
  unsigned 92 (by decide) row92 (by kernel_check_true) tags92 replay92

theorem checked93 : PhysicalChartRanks.Checked (Archive.basis 3 93) :=
  unsigned 93 (by decide) row93 (by kernel_check_true) tags93 replay93

theorem checked94 : PhysicalChartRanks.Checked (Archive.basis 3 94) :=
  unsigned 94 (by decide) row94 (by kernel_check_true) tags94 replay94

theorem checked98 : PhysicalChartRanks.Checked (Archive.basis 3 98) :=
  unsigned 98 (by decide) row98 (by kernel_check_true) tags98 replay98

theorem checked101 : PhysicalChartRanks.Checked (Archive.basis 3 101) :=
  unsigned 101 (by decide) row101 (by kernel_check_true) tags101 replay101

theorem checked102 : PhysicalChartRanks.Checked (Archive.basis 3 102) :=
  unsigned 102 (by decide) row102 (by kernel_check_true) tags102 replay102

def verifiedUnsigned02 : Verified 3 := Verified.ofList [
  Verified.single checked66,
  Verified.single checked68,
  Verified.single checked69,
  Verified.single checked74,
  Verified.single checked76,
  Verified.single checked86,
  Verified.single checked92,
  Verified.single checked93,
  Verified.single checked94,
  Verified.single checked98,
  Verified.single checked101,
  Verified.single checked102]

end Levine.RankThreeLowCharts
