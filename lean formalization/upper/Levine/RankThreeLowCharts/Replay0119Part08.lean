import Levine.RankThreeLowCharts.Replay0119Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem part119_8 : Segment (row119.lightSlot flats119 terminal119) 8 9 :=
  @segment _ 8 1 (by kernel_check_true)
theorem part119_9 : Segment (row119.lightSlot flats119 terminal119) 9 10 :=
  @segment _ 9 1 (by kernel_check_true)
theorem part119_10 : Segment (row119.lightSlot flats119 terminal119) 10 11 :=
  @segment _ 10 1 (by kernel_check_true)
theorem part119_11 : Segment (row119.lightSlot flats119 terminal119) 11 12 :=
  @segment _ 11 1 (by kernel_check_true)

end Levine.RankThreeLowCharts
