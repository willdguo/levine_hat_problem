import Levine.RankThreeLowCharts.Replay0119Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem part119_12 : Segment (row119.lightSlot flats119 terminal119) 12 13 :=
  @segment _ 12 1 (by kernel_check_true)
theorem part119_13 : Segment (row119.lightSlot flats119 terminal119) 13 14 :=
  @segment _ 13 1 (by kernel_check_true)
theorem part119_14 : Segment (row119.lightSlot flats119 terminal119) 14 15 :=
  @segment _ 14 1 (by kernel_check_true)
theorem part119_15 : Segment (row119.lightSlot flats119 terminal119) 15 16 :=
  @segment _ 15 1 (by kernel_check_true)

end Levine.RankThreeLowCharts
