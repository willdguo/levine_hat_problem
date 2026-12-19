import Levine.RankThreeLowCharts.Unsigned
import Levine.RankThreeLowCharts.Replay0104
import Levine.RankThreeLowCharts.Replay0105
import Levine.RankThreeLowCharts.Replay0107
import Levine.RankThreeLowCharts.Replay0108
import Levine.RankThreeLowCharts.Replay0109
import Levine.RankThreeLowCharts.Replay0110
import Levine.RankThreeLowCharts.Replay0111
import Levine.RankThreeLowCharts.Replay0112
import Levine.RankThreeLowCharts.Replay0116
import Levine.RankThreeLowCharts.Replay0117
import Levine.RankThreeLowCharts.Replay0118
import Levine.RankThreeLowCharts.Replay0122

namespace Levine.RankThreeLowCharts

open MiddleRankIndex SpaceCensus
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem checked104 : PhysicalChartRanks.Checked (Archive.basis 3 104) :=
  unsigned 104 (by decide) row104 (by kernel_check_true) tags104 replay104

theorem checked105 : PhysicalChartRanks.Checked (Archive.basis 3 105) :=
  unsigned 105 (by decide) row105 (by kernel_check_true) tags105 replay105

theorem checked107 : PhysicalChartRanks.Checked (Archive.basis 3 107) :=
  unsigned 107 (by decide) row107 (by kernel_check_true) tags107 replay107

theorem checked108 : PhysicalChartRanks.Checked (Archive.basis 3 108) :=
  unsigned 108 (by decide) row108 (by kernel_check_true) tags108 replay108

theorem checked109 : PhysicalChartRanks.Checked (Archive.basis 3 109) :=
  unsigned 109 (by decide) row109 (by kernel_check_true) tags109 replay109

theorem checked110 : PhysicalChartRanks.Checked (Archive.basis 3 110) :=
  unsigned 110 (by decide) row110 (by kernel_check_true) tags110 replay110

theorem checked111 : PhysicalChartRanks.Checked (Archive.basis 3 111) :=
  unsigned 111 (by decide) row111 (by kernel_check_true) tags111 replay111

theorem checked112 : PhysicalChartRanks.Checked (Archive.basis 3 112) :=
  unsigned 112 (by decide) row112 (by kernel_check_true) tags112 replay112

theorem checked116 : PhysicalChartRanks.Checked (Archive.basis 3 116) :=
  unsigned 116 (by decide) row116 (by kernel_check_true) tags116 replay116

theorem checked117 : PhysicalChartRanks.Checked (Archive.basis 3 117) :=
  unsigned 117 (by decide) row117 (by kernel_check_true) tags117 replay117

theorem checked118 : PhysicalChartRanks.Checked (Archive.basis 3 118) :=
  unsigned 118 (by decide) row118 (by kernel_check_true) tags118 replay118

theorem checked122 : PhysicalChartRanks.Checked (Archive.basis 3 122) :=
  unsigned 122 (by decide) row122 (by kernel_check_true) tags122 replay122

def verifiedUnsigned03 : Verified 3 := Verified.ofList [
  Verified.single checked104,
  Verified.single checked105,
  Verified.single checked107,
  Verified.single checked108,
  Verified.single checked109,
  Verified.single checked110,
  Verified.single checked111,
  Verified.single checked112,
  Verified.single checked116,
  Verified.single checked117,
  Verified.single checked118,
  Verified.single checked122]

end Levine.RankThreeLowCharts
