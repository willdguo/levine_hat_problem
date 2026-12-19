import Levine.RankThreeLowCharts.Unsigned
import Levine.RankThreeLowCharts.Replay0033
import Levine.RankThreeLowCharts.Replay0035
import Levine.RankThreeLowCharts.Replay0036
import Levine.RankThreeLowCharts.Replay0037
import Levine.RankThreeLowCharts.Replay0038
import Levine.RankThreeLowCharts.Replay0039
import Levine.RankThreeLowCharts.Replay0040
import Levine.RankThreeLowCharts.Replay0046
import Levine.RankThreeLowCharts.Replay0048
import Levine.RankThreeLowCharts.Replay0060
import Levine.RankThreeLowCharts.Replay0062
import Levine.RankThreeLowCharts.Replay0065

namespace Levine.RankThreeLowCharts

open MiddleRankIndex SpaceCensus
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem checked33 : PhysicalChartRanks.Checked (Archive.basis 3 33) :=
  unsigned 33 (by decide) row33 (by kernel_check_true) tags33 replay33

theorem checked35 : PhysicalChartRanks.Checked (Archive.basis 3 35) :=
  unsigned 35 (by decide) row35 (by kernel_check_true) tags35 replay35

theorem checked36 : PhysicalChartRanks.Checked (Archive.basis 3 36) :=
  unsigned 36 (by decide) row36 (by kernel_check_true) tags36 replay36

theorem checked37 : PhysicalChartRanks.Checked (Archive.basis 3 37) :=
  unsigned 37 (by decide) row37 (by kernel_check_true) tags37 replay37

theorem checked38 : PhysicalChartRanks.Checked (Archive.basis 3 38) :=
  unsigned 38 (by decide) row38 (by kernel_check_true) tags38 replay38

theorem checked39 : PhysicalChartRanks.Checked (Archive.basis 3 39) :=
  unsigned 39 (by decide) row39 (by kernel_check_true) tags39 replay39

theorem checked40 : PhysicalChartRanks.Checked (Archive.basis 3 40) :=
  unsigned 40 (by decide) row40 (by kernel_check_true) tags40 replay40

theorem checked46 : PhysicalChartRanks.Checked (Archive.basis 3 46) :=
  unsigned 46 (by decide) row46 (by kernel_check_true) tags46 replay46

theorem checked48 : PhysicalChartRanks.Checked (Archive.basis 3 48) :=
  unsigned 48 (by decide) row48 (by kernel_check_true) tags48 replay48

theorem checked60 : PhysicalChartRanks.Checked (Archive.basis 3 60) :=
  unsigned 60 (by decide) row60 (by kernel_check_true) tags60 replay60

theorem checked62 : PhysicalChartRanks.Checked (Archive.basis 3 62) :=
  unsigned 62 (by decide) row62 (by kernel_check_true) tags62 replay62

theorem checked65 : PhysicalChartRanks.Checked (Archive.basis 3 65) :=
  unsigned 65 (by decide) row65 (by kernel_check_true) tags65 replay65

def verifiedUnsigned01 : Verified 3 := Verified.ofList [
  Verified.single checked33,
  Verified.single checked35,
  Verified.single checked36,
  Verified.single checked37,
  Verified.single checked38,
  Verified.single checked39,
  Verified.single checked40,
  Verified.single checked46,
  Verified.single checked48,
  Verified.single checked60,
  Verified.single checked62,
  Verified.single checked65]

end Levine.RankThreeLowCharts
