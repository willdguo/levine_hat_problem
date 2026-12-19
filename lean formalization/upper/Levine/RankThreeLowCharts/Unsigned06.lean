import Levine.RankThreeLowCharts.Unsigned
import Levine.RankThreeLowCharts.Replay0247
import Levine.RankThreeLowCharts.Replay0248
import Levine.RankThreeLowCharts.Replay0254
import Levine.RankThreeLowCharts.Replay0257
import Levine.RankThreeLowCharts.Replay0268
import Levine.RankThreeLowCharts.Replay0269
import Levine.RankThreeLowCharts.Replay0270
import Levine.RankThreeLowCharts.Replay0271
import Levine.RankThreeLowCharts.Replay0272
import Levine.RankThreeLowCharts.Replay0280
import Levine.RankThreeLowCharts.Replay0288
import Levine.RankThreeLowCharts.Replay0289

namespace Levine.RankThreeLowCharts

open MiddleRankIndex SpaceCensus
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem checked247 : PhysicalChartRanks.Checked (Archive.basis 3 247) :=
  unsigned 247 (by decide) row247 (by kernel_check_true) tags247 replay247

theorem checked248 : PhysicalChartRanks.Checked (Archive.basis 3 248) :=
  unsigned 248 (by decide) row248 (by kernel_check_true) tags248 replay248

theorem checked254 : PhysicalChartRanks.Checked (Archive.basis 3 254) :=
  unsigned 254 (by decide) row254 (by kernel_check_true) tags254 replay254

theorem checked257 : PhysicalChartRanks.Checked (Archive.basis 3 257) :=
  unsigned 257 (by decide) row257 (by kernel_check_true) tags257 replay257

theorem checked268 : PhysicalChartRanks.Checked (Archive.basis 3 268) :=
  unsigned 268 (by decide) row268 (by kernel_check_true) tags268 replay268

theorem checked269 : PhysicalChartRanks.Checked (Archive.basis 3 269) :=
  unsigned 269 (by decide) row269 (by kernel_check_true) tags269 replay269

theorem checked270 : PhysicalChartRanks.Checked (Archive.basis 3 270) :=
  unsigned 270 (by decide) row270 (by kernel_check_true) tags270 replay270

theorem checked271 : PhysicalChartRanks.Checked (Archive.basis 3 271) :=
  unsigned 271 (by decide) row271 (by kernel_check_true) tags271 replay271

theorem checked272 : PhysicalChartRanks.Checked (Archive.basis 3 272) :=
  unsigned 272 (by decide) row272 (by kernel_check_true) tags272 replay272

theorem checked280 : PhysicalChartRanks.Checked (Archive.basis 3 280) :=
  unsigned 280 (by decide) row280 (by kernel_check_true) tags280 replay280

theorem checked288 : PhysicalChartRanks.Checked (Archive.basis 3 288) :=
  unsigned 288 (by decide) row288 (by kernel_check_true) tags288 replay288

theorem checked289 : PhysicalChartRanks.Checked (Archive.basis 3 289) :=
  unsigned 289 (by decide) row289 (by kernel_check_true) tags289 replay289

def verifiedUnsigned06 : Verified 3 := Verified.ofList [
  Verified.single checked247,
  Verified.single checked248,
  Verified.single checked254,
  Verified.single checked257,
  Verified.single checked268,
  Verified.single checked269,
  Verified.single checked270,
  Verified.single checked271,
  Verified.single checked272,
  Verified.single checked280,
  Verified.single checked288,
  Verified.single checked289]

end Levine.RankThreeLowCharts
