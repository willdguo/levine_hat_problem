import Levine.RankThreeLowCharts.Unsigned
import Levine.RankThreeLowCharts.Replay0318
import Levine.RankThreeLowCharts.Replay0319
import Levine.RankThreeLowCharts.Replay0321
import Levine.RankThreeLowCharts.Replay0323
import Levine.RankThreeLowCharts.Replay0324
import Levine.RankThreeLowCharts.Replay0325
import Levine.RankThreeLowCharts.Replay0326
import Levine.RankThreeLowCharts.Replay0329
import Levine.RankThreeLowCharts.Replay0333
import Levine.RankThreeLowCharts.Replay0334
import Levine.RankThreeLowCharts.Replay0339
import Levine.RankThreeLowCharts.Replay0344

namespace Levine.RankThreeLowCharts

open MiddleRankIndex SpaceCensus
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem checked318 : PhysicalChartRanks.Checked (Archive.basis 3 318) :=
  unsigned 318 (by decide) row318 (by kernel_check_true) tags318 replay318

theorem checked319 : PhysicalChartRanks.Checked (Archive.basis 3 319) :=
  unsigned 319 (by decide) row319 (by kernel_check_true) tags319 replay319

theorem checked321 : PhysicalChartRanks.Checked (Archive.basis 3 321) :=
  unsigned 321 (by decide) row321 (by kernel_check_true) tags321 replay321

theorem checked323 : PhysicalChartRanks.Checked (Archive.basis 3 323) :=
  unsigned 323 (by decide) row323 (by kernel_check_true) tags323 replay323

theorem checked324 : PhysicalChartRanks.Checked (Archive.basis 3 324) :=
  unsigned 324 (by decide) row324 (by kernel_check_true) tags324 replay324

theorem checked325 : PhysicalChartRanks.Checked (Archive.basis 3 325) :=
  unsigned 325 (by decide) row325 (by kernel_check_true) tags325 replay325

theorem checked326 : PhysicalChartRanks.Checked (Archive.basis 3 326) :=
  unsigned 326 (by decide) row326 (by kernel_check_true) tags326 replay326

theorem checked329 : PhysicalChartRanks.Checked (Archive.basis 3 329) :=
  unsigned 329 (by decide) row329 (by kernel_check_true) tags329 replay329

theorem checked333 : PhysicalChartRanks.Checked (Archive.basis 3 333) :=
  unsigned 333 (by decide) row333 (by kernel_check_true) tags333 replay333

theorem checked334 : PhysicalChartRanks.Checked (Archive.basis 3 334) :=
  unsigned 334 (by decide) row334 (by kernel_check_true) tags334 replay334

theorem checked339 : PhysicalChartRanks.Checked (Archive.basis 3 339) :=
  unsigned 339 (by decide) row339 (by kernel_check_true) tags339 replay339

theorem checked344 : PhysicalChartRanks.Checked (Archive.basis 3 344) :=
  unsigned 344 (by decide) row344 (by kernel_check_true) tags344 replay344

def verifiedUnsigned08 : Verified 3 := Verified.ofList [
  Verified.single checked318,
  Verified.single checked319,
  Verified.single checked321,
  Verified.single checked323,
  Verified.single checked324,
  Verified.single checked325,
  Verified.single checked326,
  Verified.single checked329,
  Verified.single checked333,
  Verified.single checked334,
  Verified.single checked339,
  Verified.single checked344]

end Levine.RankThreeLowCharts
