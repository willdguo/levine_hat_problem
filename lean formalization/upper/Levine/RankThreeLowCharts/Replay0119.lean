import Levine.RankThreeLowCharts.Replay0119Part00
import Levine.RankThreeLowCharts.Replay0119Part04
import Levine.RankThreeLowCharts.Replay0119Part08
import Levine.RankThreeLowCharts.Replay0119Part12
import Levine.RankThreeLowCharts.Replay0119Part16
import Levine.RankThreeLowCharts.Replay0119Part20
import Levine.RankThreeLowCharts.Replay0119Part24
import Levine.RankThreeLowCharts.Replay0119Part28
import Levine.RankThreeLowCharts.Replay0119Part32
import Levine.RankThreeLowCharts.Replay0119Part36
import Levine.RankThreeLowCharts.Replay0119Part40
import Levine.RankThreeLowCharts.Replay0119Part44
import Levine.RankThreeLowCharts.Replay0119Part48
import Levine.RankThreeLowCharts.Replay0119Part52
import Levine.RankThreeLowCharts.Replay0119Part56
import Levine.RankThreeLowCharts.Replay0119Part60

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem replay119 : row119.run terminal119 = true :=
  row119.run_of_light_segment flats119 allowed119 terminal119 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine (combine (combine part119_0 part119_1) (combine part119_2 part119_3)) (combine (combine part119_4 part119_5) (combine part119_6 part119_7))) (combine (combine (combine part119_8 part119_9) (combine part119_10 part119_11)) (combine (combine part119_12 part119_13) (combine part119_14 part119_15)))) (combine (combine (combine (combine part119_16 part119_17) (combine part119_18 part119_19)) (combine (combine part119_20 part119_21) (combine part119_22 part119_23))) (combine (combine (combine part119_24 part119_25) (combine part119_26 part119_27)) (combine (combine part119_28 part119_29) (combine part119_30 part119_31))))) (combine (combine (combine (combine (combine part119_32 part119_33) (combine part119_34 part119_35)) (combine (combine part119_36 part119_37) (combine part119_38 part119_39))) (combine (combine (combine part119_40 part119_41) (combine part119_42 part119_43)) (combine (combine part119_44 part119_45) (combine part119_46 part119_47)))) (combine (combine (combine (combine part119_48 part119_49) (combine part119_50 part119_51)) (combine (combine part119_52 part119_53) (combine part119_54 part119_55))) (combine (combine (combine part119_56 part119_57) (combine part119_58 part119_59)) (combine (combine part119_60 part119_61) (combine part119_62 part119_63))))))

end Levine.RankThreeLowCharts
