import Levine.RankThreeLowCharts.Replay1119Part00
import Levine.RankThreeLowCharts.Replay1119Part04
import Levine.RankThreeLowCharts.Replay1119Part08
import Levine.RankThreeLowCharts.Replay1119Part12
import Levine.RankThreeLowCharts.Replay1119Part16
import Levine.RankThreeLowCharts.Replay1119Part20
import Levine.RankThreeLowCharts.Replay1119Part24
import Levine.RankThreeLowCharts.Replay1119Part28
import Levine.RankThreeLowCharts.Replay1119Part32
import Levine.RankThreeLowCharts.Replay1119Part36
import Levine.RankThreeLowCharts.Replay1119Part40
import Levine.RankThreeLowCharts.Replay1119Part44
import Levine.RankThreeLowCharts.Replay1119Part48
import Levine.RankThreeLowCharts.Replay1119Part52
import Levine.RankThreeLowCharts.Replay1119Part56
import Levine.RankThreeLowCharts.Replay1119Part60

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem replay1119 : row1119.run terminal1119 = true :=
  row1119.run_of_light_segment flats1119 allowed1119 terminal1119 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1119_0 part1119_4) (combine part1119_8 part1119_12)) (combine (combine part1119_16 part1119_20) (combine part1119_24 part1119_28))) (combine (combine (combine part1119_32 part1119_36) (combine part1119_40 part1119_44)) (combine (combine part1119_48 part1119_52) (combine part1119_56 part1119_60))))

end Levine.RankThreeLowCharts
