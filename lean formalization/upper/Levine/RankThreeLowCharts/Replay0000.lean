import Levine.RankThreeLowCharts.Replay0000Part00
import Levine.RankThreeLowCharts.Replay0000Part04
import Levine.RankThreeLowCharts.Replay0000Part08
import Levine.RankThreeLowCharts.Replay0000Part12
import Levine.RankThreeLowCharts.Replay0000Part16
import Levine.RankThreeLowCharts.Replay0000Part20
import Levine.RankThreeLowCharts.Replay0000Part24
import Levine.RankThreeLowCharts.Replay0000Part28
import Levine.RankThreeLowCharts.Replay0000Part32
import Levine.RankThreeLowCharts.Replay0000Part36
import Levine.RankThreeLowCharts.Replay0000Part40
import Levine.RankThreeLowCharts.Replay0000Part44
import Levine.RankThreeLowCharts.Replay0000Part48
import Levine.RankThreeLowCharts.Replay0000Part52
import Levine.RankThreeLowCharts.Replay0000Part56
import Levine.RankThreeLowCharts.Replay0000Part60

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem replay0 : row0.run terminal0 = true :=
  row0.run_of_light_segment flats0 allowed0 terminal0 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part0_0 part0_4) (combine part0_8 part0_12)) (combine (combine part0_16 part0_20) (combine part0_24 part0_28))) (combine (combine (combine part0_32 part0_36) (combine part0_40 part0_44)) (combine (combine part0_48 part0_52) (combine part0_56 part0_60))))

end Levine.RankThreeLowCharts
