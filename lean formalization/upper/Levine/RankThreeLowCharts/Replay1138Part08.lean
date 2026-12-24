import Levine.RankThreeLowCharts.Replay1138Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot1138_8 : Segment (row1138.lightSlot flats1138 terminal1138) 8 9 :=
  @segment _ 8 1 (by kernel_check_true)

private theorem slot1138_9 : Segment (row1138.lightSlot flats1138 terminal1138) 9 10 :=
  @segment _ 9 1 (by kernel_check_true)

private theorem slot1138_10 : Segment (row1138.lightSlot flats1138 terminal1138) 10 11 :=
  @segment _ 10 1 (by kernel_check_true)

private theorem slot1138_11 : Segment (row1138.lightSlot flats1138 terminal1138) 11 12 :=
  @segment _ 11 1 (by kernel_check_true)

theorem part1138_8 : Segment (row1138.lightSlot flats1138 terminal1138) 8 12 :=
  combine (combine slot1138_8 slot1138_9) (combine slot1138_10 slot1138_11)

end Levine.RankThreeLowCharts
