import Levine.RankThreeLowCharts.Replay1138Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot1138_12 : Segment (row1138.lightSlot flats1138 terminal1138) 12 13 :=
  @segment _ 12 1 (by kernel_check_true)

private theorem slot1138_13 : Segment (row1138.lightSlot flats1138 terminal1138) 13 14 :=
  @segment _ 13 1 (by kernel_check_true)

private theorem slot1138_14 : Segment (row1138.lightSlot flats1138 terminal1138) 14 15 :=
  @segment _ 14 1 (by kernel_check_true)

private theorem slot1138_15 : Segment (row1138.lightSlot flats1138 terminal1138) 15 16 :=
  @segment _ 15 1 (by kernel_check_true)

theorem part1138_12 : Segment (row1138.lightSlot flats1138 terminal1138) 12 16 :=
  combine (combine slot1138_12 slot1138_13) (combine slot1138_14 slot1138_15)

end Levine.RankThreeLowCharts
