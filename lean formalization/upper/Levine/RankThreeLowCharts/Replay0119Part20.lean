import Levine.RankThreeLowCharts.Replay0119Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem part119_20 : Segment (row119.lightSlot flats119 terminal119) 20 21 :=
  @segment _ 20 1 (by kernel_check_true)
theorem part119_21 : Segment (row119.lightSlot flats119 terminal119) 21 22 :=
  @segment _ 21 1 (by kernel_check_true)
theorem part119_22 : Segment (row119.lightSlot flats119 terminal119) 22 23 :=
  @segment _ 22 1 (by kernel_check_true)
theorem part119_23 : Segment (row119.lightSlot flats119 terminal119) 23 24 :=
  @segment _ 23 1 (by kernel_check_true)

end Levine.RankThreeLowCharts
