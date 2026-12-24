import Levine.RankThreeLowCharts.Replay1337Part00
import Levine.RankThreeLowCharts.Replay1337Part04
import Levine.RankThreeLowCharts.Replay1337Part08
import Levine.RankThreeLowCharts.Replay1337Part12
import Levine.RankThreeLowCharts.Replay1337Part16
import Levine.RankThreeLowCharts.Replay1337Part20
import Levine.RankThreeLowCharts.Replay1337Part24
import Levine.RankThreeLowCharts.Replay1337Part28
import Levine.RankThreeLowCharts.Replay1337Part32
import Levine.RankThreeLowCharts.Replay1337Part36
import Levine.RankThreeLowCharts.Replay1337Part40
import Levine.RankThreeLowCharts.Replay1337Part44
import Levine.RankThreeLowCharts.Replay1337Part48
import Levine.RankThreeLowCharts.Replay1337Part52
import Levine.RankThreeLowCharts.Replay1337Part56
import Levine.RankThreeLowCharts.Replay1337Part60

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem replay1337 : row1337.run terminal1337 = true :=
  row1337.run_of_light_segment flats1337 allowed1337 terminal1337 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1337_0 part1337_4) (combine part1337_8 part1337_12)) (combine (combine part1337_16 part1337_20) (combine part1337_24 part1337_28))) (combine (combine (combine part1337_32 part1337_36) (combine part1337_40 part1337_44)) (combine (combine part1337_48 part1337_52) (combine part1337_56 part1337_60))))

end Levine.RankThreeLowCharts
