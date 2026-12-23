import Levine.RankThreeLowCharts.Replay0119Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem part119_4 : Segment (row119.lightSlot flats119 terminal119) 4 5 :=
  @segment _ 4 1 (by kernel_check_true)
theorem part119_5 : Segment (row119.lightSlot flats119 terminal119) 5 6 :=
  @segment _ 5 1 (by kernel_check_true)
theorem part119_6 : Segment (row119.lightSlot flats119 terminal119) 6 7 :=
  @segment _ 6 1 (by kernel_check_true)
theorem part119_7 : Segment (row119.lightSlot flats119 terminal119) 7 8 :=
  @segment _ 7 1 (by kernel_check_true)

end Levine.RankThreeLowCharts
