import Levine.RankThreeLowCharts.Replay1475Part00
import Levine.RankThreeLowCharts.Replay1475Part04
import Levine.RankThreeLowCharts.Replay1475Part08
import Levine.RankThreeLowCharts.Replay1475Part12
import Levine.RankThreeLowCharts.Replay1475Part16
import Levine.RankThreeLowCharts.Replay1475Part20
import Levine.RankThreeLowCharts.Replay1475Part24
import Levine.RankThreeLowCharts.Replay1475Part28
import Levine.RankThreeLowCharts.Replay1475Part32
import Levine.RankThreeLowCharts.Replay1475Part36
import Levine.RankThreeLowCharts.Replay1475Part40
import Levine.RankThreeLowCharts.Replay1475Part44
import Levine.RankThreeLowCharts.Replay1475Part48
import Levine.RankThreeLowCharts.Replay1475Part52
import Levine.RankThreeLowCharts.Replay1475Part56
import Levine.RankThreeLowCharts.Replay1475Part60

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem replay1475 : row1475.run terminal1475 = true :=
  row1475.run_of_light_segment flats1475 allowed1475 terminal1475 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1475_0 part1475_4) (combine part1475_8 part1475_12)) (combine (combine part1475_16 part1475_20) (combine part1475_24 part1475_28))) (combine (combine (combine part1475_32 part1475_36) (combine part1475_40 part1475_44)) (combine (combine part1475_48 part1475_52) (combine part1475_56 part1475_60))))

end Levine.RankThreeLowCharts
