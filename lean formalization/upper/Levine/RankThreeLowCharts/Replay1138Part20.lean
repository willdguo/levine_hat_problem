import Levine.RankThreeLowCharts.Replay1138Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot1138_20 : Segment (row1138.lightSlot flats1138 terminal1138) 20 21 :=
  @segment _ 20 1 (by kernel_check_true)

private theorem slot1138_21 : Segment (row1138.lightSlot flats1138 terminal1138) 21 22 :=
  @segment _ 21 1 (by kernel_check_true)

private theorem slot1138_22 : Segment (row1138.lightSlot flats1138 terminal1138) 22 23 :=
  @segment _ 22 1 (by kernel_check_true)

private theorem slot1138_23 : Segment (row1138.lightSlot flats1138 terminal1138) 23 24 :=
  @segment _ 23 1 (by kernel_check_true)

theorem part1138_20 : Segment (row1138.lightSlot flats1138 terminal1138) 20 24 :=
  combine (combine slot1138_20 slot1138_21) (combine slot1138_22 slot1138_23)

end Levine.RankThreeLowCharts
