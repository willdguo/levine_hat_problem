import Levine.RankThreeLowCharts.Replay1138Part00
import Levine.RankThreeLowCharts.Replay1138Part04
import Levine.RankThreeLowCharts.Replay1138Part08
import Levine.RankThreeLowCharts.Replay1138Part12
import Levine.RankThreeLowCharts.Replay1138Part16
import Levine.RankThreeLowCharts.Replay1138Part20
import Levine.RankThreeLowCharts.Replay1138Part24
import Levine.RankThreeLowCharts.Replay1138Part28
import Levine.RankThreeLowCharts.Replay1138Part32
import Levine.RankThreeLowCharts.Replay1138Part36
import Levine.RankThreeLowCharts.Replay1138Part40
import Levine.RankThreeLowCharts.Replay1138Part44
import Levine.RankThreeLowCharts.Replay1138Part48
import Levine.RankThreeLowCharts.Replay1138Part52
import Levine.RankThreeLowCharts.Replay1138Part56
import Levine.RankThreeLowCharts.Replay1138Part60

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem replay1138 : row1138.run terminal1138 = true :=
  row1138.run_of_light_segment flats1138 allowed1138 terminal1138 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1138_0 part1138_4) (combine part1138_8 part1138_12)) (combine (combine part1138_16 part1138_20) (combine part1138_24 part1138_28))) (combine (combine (combine part1138_32 part1138_36) (combine part1138_40 part1138_44)) (combine (combine part1138_48 part1138_52) (combine part1138_56 part1138_60))))

end Levine.RankThreeLowCharts
