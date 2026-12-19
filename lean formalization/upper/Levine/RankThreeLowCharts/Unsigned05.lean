import Levine.RankThreeLowCharts.Unsigned
import Levine.RankThreeLowCharts.Replay0154
import Levine.RankThreeLowCharts.Replay0162
import Levine.RankThreeLowCharts.Replay0164
import Levine.RankThreeLowCharts.Replay0167
import Levine.RankThreeLowCharts.Replay0176
import Levine.RankThreeLowCharts.Replay0220
import Levine.RankThreeLowCharts.Replay0222
import Levine.RankThreeLowCharts.Replay0237
import Levine.RankThreeLowCharts.Replay0238
import Levine.RankThreeLowCharts.Replay0240
import Levine.RankThreeLowCharts.Replay0243
import Levine.RankThreeLowCharts.Replay0244

namespace Levine.RankThreeLowCharts

open MiddleRankIndex SpaceCensus
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem checked154 : PhysicalChartRanks.Checked (Archive.basis 3 154) :=
  unsigned 154 (by decide) row154 (by kernel_check_true) tags154 replay154

theorem checked162 : PhysicalChartRanks.Checked (Archive.basis 3 162) :=
  unsigned 162 (by decide) row162 (by kernel_check_true) tags162 replay162

theorem checked164 : PhysicalChartRanks.Checked (Archive.basis 3 164) :=
  unsigned 164 (by decide) row164 (by kernel_check_true) tags164 replay164

theorem checked167 : PhysicalChartRanks.Checked (Archive.basis 3 167) :=
  unsigned 167 (by decide) row167 (by kernel_check_true) tags167 replay167

theorem checked176 : PhysicalChartRanks.Checked (Archive.basis 3 176) :=
  unsigned 176 (by decide) row176 (by kernel_check_true) tags176 replay176

theorem checked220 : PhysicalChartRanks.Checked (Archive.basis 3 220) :=
  unsigned 220 (by decide) row220 (by kernel_check_true) tags220 replay220

theorem checked222 : PhysicalChartRanks.Checked (Archive.basis 3 222) :=
  unsigned 222 (by decide) row222 (by kernel_check_true) tags222 replay222

theorem checked237 : PhysicalChartRanks.Checked (Archive.basis 3 237) :=
  unsigned 237 (by decide) row237 (by kernel_check_true) tags237 replay237

theorem checked238 : PhysicalChartRanks.Checked (Archive.basis 3 238) :=
  unsigned 238 (by decide) row238 (by kernel_check_true) tags238 replay238

theorem checked240 : PhysicalChartRanks.Checked (Archive.basis 3 240) :=
  unsigned 240 (by decide) row240 (by kernel_check_true) tags240 replay240

theorem checked243 : PhysicalChartRanks.Checked (Archive.basis 3 243) :=
  unsigned 243 (by decide) row243 (by kernel_check_true) tags243 replay243

theorem checked244 : PhysicalChartRanks.Checked (Archive.basis 3 244) :=
  unsigned 244 (by decide) row244 (by kernel_check_true) tags244 replay244

def verifiedUnsigned05 : Verified 3 := Verified.ofList [
  Verified.single checked154,
  Verified.single checked162,
  Verified.single checked164,
  Verified.single checked167,
  Verified.single checked176,
  Verified.single checked220,
  Verified.single checked222,
  Verified.single checked237,
  Verified.single checked238,
  Verified.single checked240,
  Verified.single checked243,
  Verified.single checked244]

end Levine.RankThreeLowCharts
