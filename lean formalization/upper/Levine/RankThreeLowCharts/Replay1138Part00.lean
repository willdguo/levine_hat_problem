import Levine.RankThreeLowCharts.Replay1138Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot1138_0 : Segment (row1138.lightSlot flats1138 terminal1138) 0 1 :=
  @segment _ 0 1 (by kernel_check_true)

private theorem slot1138_1 : Segment (row1138.lightSlot flats1138 terminal1138) 1 2 :=
  @segment _ 1 1 (by kernel_check_true)

private theorem slot1138_2 : Segment (row1138.lightSlot flats1138 terminal1138) 2 3 :=
  @segment _ 2 1 (by kernel_check_true)

private theorem slot1138_3 : Segment (row1138.lightSlot flats1138 terminal1138) 3 4 :=
  @segment _ 3 1 (by kernel_check_true)

theorem part1138_0 : Segment (row1138.lightSlot flats1138 terminal1138) 0 4 :=
  combine (combine slot1138_0 slot1138_1) (combine slot1138_2 slot1138_3)

end Levine.RankThreeLowCharts
