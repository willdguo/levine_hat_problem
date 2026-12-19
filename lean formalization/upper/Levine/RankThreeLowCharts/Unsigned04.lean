import Levine.RankThreeLowCharts.Unsigned
import Levine.RankThreeLowCharts.Replay0124
import Levine.RankThreeLowCharts.Replay0125
import Levine.RankThreeLowCharts.Replay0126
import Levine.RankThreeLowCharts.Replay0128
import Levine.RankThreeLowCharts.Replay0129
import Levine.RankThreeLowCharts.Replay0132
import Levine.RankThreeLowCharts.Replay0134
import Levine.RankThreeLowCharts.Replay0142
import Levine.RankThreeLowCharts.Replay0148
import Levine.RankThreeLowCharts.Replay0151
import Levine.RankThreeLowCharts.Replay0152
import Levine.RankThreeLowCharts.Replay0153

namespace Levine.RankThreeLowCharts

open MiddleRankIndex SpaceCensus
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem checked124 : PhysicalChartRanks.Checked (Archive.basis 3 124) :=
  unsigned 124 (by decide) row124 (by kernel_check_true) tags124 replay124

theorem checked125 : PhysicalChartRanks.Checked (Archive.basis 3 125) :=
  unsigned 125 (by decide) row125 (by kernel_check_true) tags125 replay125

theorem checked126 : PhysicalChartRanks.Checked (Archive.basis 3 126) :=
  unsigned 126 (by decide) row126 (by kernel_check_true) tags126 replay126

theorem checked128 : PhysicalChartRanks.Checked (Archive.basis 3 128) :=
  unsigned 128 (by decide) row128 (by kernel_check_true) tags128 replay128

theorem checked129 : PhysicalChartRanks.Checked (Archive.basis 3 129) :=
  unsigned 129 (by decide) row129 (by kernel_check_true) tags129 replay129

theorem checked132 : PhysicalChartRanks.Checked (Archive.basis 3 132) :=
  unsigned 132 (by decide) row132 (by kernel_check_true) tags132 replay132

theorem checked134 : PhysicalChartRanks.Checked (Archive.basis 3 134) :=
  unsigned 134 (by decide) row134 (by kernel_check_true) tags134 replay134

theorem checked142 : PhysicalChartRanks.Checked (Archive.basis 3 142) :=
  unsigned 142 (by decide) row142 (by kernel_check_true) tags142 replay142

theorem checked148 : PhysicalChartRanks.Checked (Archive.basis 3 148) :=
  unsigned 148 (by decide) row148 (by kernel_check_true) tags148 replay148

theorem checked151 : PhysicalChartRanks.Checked (Archive.basis 3 151) :=
  unsigned 151 (by decide) row151 (by kernel_check_true) tags151 replay151

theorem checked152 : PhysicalChartRanks.Checked (Archive.basis 3 152) :=
  unsigned 152 (by decide) row152 (by kernel_check_true) tags152 replay152

theorem checked153 : PhysicalChartRanks.Checked (Archive.basis 3 153) :=
  unsigned 153 (by decide) row153 (by kernel_check_true) tags153 replay153

def verifiedUnsigned04 : Verified 3 := Verified.ofList [
  Verified.single checked124,
  Verified.single checked125,
  Verified.single checked126,
  Verified.single checked128,
  Verified.single checked129,
  Verified.single checked132,
  Verified.single checked134,
  Verified.single checked142,
  Verified.single checked148,
  Verified.single checked151,
  Verified.single checked152,
  Verified.single checked153]

end Levine.RankThreeLowCharts
