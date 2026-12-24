import Levine.RankThreeLowCharts.Replay1478Part00
import Levine.RankThreeLowCharts.Replay1478Part04
import Levine.RankThreeLowCharts.Replay1478Part08
import Levine.RankThreeLowCharts.Replay1478Part12
import Levine.RankThreeLowCharts.Replay1478Part16
import Levine.RankThreeLowCharts.Replay1478Part20
import Levine.RankThreeLowCharts.Replay1478Part24
import Levine.RankThreeLowCharts.Replay1478Part28
import Levine.RankThreeLowCharts.Replay1478Part32
import Levine.RankThreeLowCharts.Replay1478Part36
import Levine.RankThreeLowCharts.Replay1478Part40
import Levine.RankThreeLowCharts.Replay1478Part44
import Levine.RankThreeLowCharts.Replay1478Part48
import Levine.RankThreeLowCharts.Replay1478Part52
import Levine.RankThreeLowCharts.Replay1478Part56
import Levine.RankThreeLowCharts.Replay1478Part60

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem replay1478 : row1478.run terminal1478 = true :=
  row1478.run_of_light_segment flats1478 allowed1478 terminal1478 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1478_0 part1478_4) (combine part1478_8 part1478_12)) (combine (combine part1478_16 part1478_20) (combine part1478_24 part1478_28))) (combine (combine (combine part1478_32 part1478_36) (combine part1478_40 part1478_44)) (combine (combine part1478_48 part1478_52) (combine part1478_56 part1478_60))))

end Levine.RankThreeLowCharts
