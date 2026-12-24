import Levine.RankThreeLowCharts.Replay1208Part00
import Levine.RankThreeLowCharts.Replay1208Part04
import Levine.RankThreeLowCharts.Replay1208Part08
import Levine.RankThreeLowCharts.Replay1208Part12
import Levine.RankThreeLowCharts.Replay1208Part16
import Levine.RankThreeLowCharts.Replay1208Part20
import Levine.RankThreeLowCharts.Replay1208Part24
import Levine.RankThreeLowCharts.Replay1208Part28
import Levine.RankThreeLowCharts.Replay1208Part32
import Levine.RankThreeLowCharts.Replay1208Part36
import Levine.RankThreeLowCharts.Replay1208Part40
import Levine.RankThreeLowCharts.Replay1208Part44
import Levine.RankThreeLowCharts.Replay1208Part48
import Levine.RankThreeLowCharts.Replay1208Part52
import Levine.RankThreeLowCharts.Replay1208Part56
import Levine.RankThreeLowCharts.Replay1208Part60

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem replay1208 : row1208.run terminal1208 = true :=
  row1208.run_of_light_segment flats1208 allowed1208 terminal1208 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1208_0 part1208_4) (combine part1208_8 part1208_12)) (combine (combine part1208_16 part1208_20) (combine part1208_24 part1208_28))) (combine (combine (combine part1208_32 part1208_36) (combine part1208_40 part1208_44)) (combine (combine part1208_48 part1208_52) (combine part1208_56 part1208_60))))

end Levine.RankThreeLowCharts
