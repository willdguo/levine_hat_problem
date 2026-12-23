import Levine.RankThreeLowCharts.Replay0119Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem part119_16 : Segment (row119.lightSlot flats119 terminal119) 16 17 :=
  @segment _ 16 1 (by kernel_check_true)
theorem part119_17 : Segment (row119.lightSlot flats119 terminal119) 17 18 :=
  @segment _ 17 1 (by kernel_check_true)
theorem part119_18 : Segment (row119.lightSlot flats119 terminal119) 18 19 :=
  @segment _ 18 1 (by kernel_check_true)
theorem part119_19 : Segment (row119.lightSlot flats119 terminal119) 19 20 :=
  @segment _ 19 1 (by kernel_check_true)

end Levine.RankThreeLowCharts
