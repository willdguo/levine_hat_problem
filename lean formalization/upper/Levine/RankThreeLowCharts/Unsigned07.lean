import Levine.RankThreeLowCharts.Unsigned
import Levine.RankThreeLowCharts.Replay0291
import Levine.RankThreeLowCharts.Replay0293
import Levine.RankThreeLowCharts.Replay0294
import Levine.RankThreeLowCharts.Replay0295
import Levine.RankThreeLowCharts.Replay0297
import Levine.RankThreeLowCharts.Replay0299
import Levine.RankThreeLowCharts.Replay0302
import Levine.RankThreeLowCharts.Replay0303
import Levine.RankThreeLowCharts.Replay0314
import Levine.RankThreeLowCharts.Replay0315
import Levine.RankThreeLowCharts.Replay0316
import Levine.RankThreeLowCharts.Replay0317

namespace Levine.RankThreeLowCharts

open MiddleRankIndex SpaceCensus
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem checked291 : PhysicalChartRanks.Checked (Archive.basis 3 291) :=
  unsigned 291 (by decide) row291 (by kernel_check_true) tags291 replay291

theorem checked293 : PhysicalChartRanks.Checked (Archive.basis 3 293) :=
  unsigned 293 (by decide) row293 (by kernel_check_true) tags293 replay293

theorem checked294 : PhysicalChartRanks.Checked (Archive.basis 3 294) :=
  unsigned 294 (by decide) row294 (by kernel_check_true) tags294 replay294

theorem checked295 : PhysicalChartRanks.Checked (Archive.basis 3 295) :=
  unsigned 295 (by decide) row295 (by kernel_check_true) tags295 replay295

theorem checked297 : PhysicalChartRanks.Checked (Archive.basis 3 297) :=
  unsigned 297 (by decide) row297 (by kernel_check_true) tags297 replay297

theorem checked299 : PhysicalChartRanks.Checked (Archive.basis 3 299) :=
  unsigned 299 (by decide) row299 (by kernel_check_true) tags299 replay299

theorem checked302 : PhysicalChartRanks.Checked (Archive.basis 3 302) :=
  unsigned 302 (by decide) row302 (by kernel_check_true) tags302 replay302

theorem checked303 : PhysicalChartRanks.Checked (Archive.basis 3 303) :=
  unsigned 303 (by decide) row303 (by kernel_check_true) tags303 replay303

theorem checked314 : PhysicalChartRanks.Checked (Archive.basis 3 314) :=
  unsigned 314 (by decide) row314 (by kernel_check_true) tags314 replay314

theorem checked315 : PhysicalChartRanks.Checked (Archive.basis 3 315) :=
  unsigned 315 (by decide) row315 (by kernel_check_true) tags315 replay315

theorem checked316 : PhysicalChartRanks.Checked (Archive.basis 3 316) :=
  unsigned 316 (by decide) row316 (by kernel_check_true) tags316 replay316

theorem checked317 : PhysicalChartRanks.Checked (Archive.basis 3 317) :=
  unsigned 317 (by decide) row317 (by kernel_check_true) tags317 replay317

def verifiedUnsigned07 : Verified 3 := Verified.ofList [
  Verified.single checked291,
  Verified.single checked293,
  Verified.single checked294,
  Verified.single checked295,
  Verified.single checked297,
  Verified.single checked299,
  Verified.single checked302,
  Verified.single checked303,
  Verified.single checked314,
  Verified.single checked315,
  Verified.single checked316,
  Verified.single checked317]

end Levine.RankThreeLowCharts
