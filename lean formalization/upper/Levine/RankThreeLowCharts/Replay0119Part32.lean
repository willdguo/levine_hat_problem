import Levine.RankThreeLowCharts.Replay0119Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem part119_32 : Segment (row119.lightSlot flats119 terminal119) 32 33 :=
  @segment _ 32 1 (by kernel_check_true)
theorem part119_33 : Segment (row119.lightSlot flats119 terminal119) 33 34 :=
  @segment _ 33 1 (by kernel_check_true)
theorem part119_34 : Segment (row119.lightSlot flats119 terminal119) 34 35 :=
  @segment _ 34 1 (by kernel_check_true)
theorem part119_35 : Segment (row119.lightSlot flats119 terminal119) 35 36 :=
  @segment _ 35 1 (by kernel_check_true)

end Levine.RankThreeLowCharts
