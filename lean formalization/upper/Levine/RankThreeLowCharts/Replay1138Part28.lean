import Levine.RankThreeLowCharts.Replay1138Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot1138_28 : Segment (row1138.lightSlot flats1138 terminal1138) 28 29 :=
  @segment _ 28 1 (by kernel_check_true)

private theorem slot1138_29 : Segment (row1138.lightSlot flats1138 terminal1138) 29 30 :=
  @segment _ 29 1 (by kernel_check_true)

private theorem slot1138_30 : Segment (row1138.lightSlot flats1138 terminal1138) 30 31 :=
  @segment _ 30 1 (by kernel_check_true)

private theorem slot1138_31 : Segment (row1138.lightSlot flats1138 terminal1138) 31 32 :=
  @segment _ 31 1 (by kernel_check_true)

theorem part1138_28 : Segment (row1138.lightSlot flats1138 terminal1138) 28 32 :=
  combine (combine slot1138_28 slot1138_29) (combine slot1138_30 slot1138_31)

end Levine.RankThreeLowCharts
