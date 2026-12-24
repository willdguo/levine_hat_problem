import Levine.RankThreeLowCharts.Replay1138Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot1138_4 : Segment (row1138.lightSlot flats1138 terminal1138) 4 5 :=
  @segment _ 4 1 (by kernel_check_true)

private theorem slot1138_5 : Segment (row1138.lightSlot flats1138 terminal1138) 5 6 :=
  @segment _ 5 1 (by kernel_check_true)

private theorem slot1138_6 : Segment (row1138.lightSlot flats1138 terminal1138) 6 7 :=
  @segment _ 6 1 (by kernel_check_true)

private theorem slot1138_7 : Segment (row1138.lightSlot flats1138 terminal1138) 7 8 :=
  @segment _ 7 1 (by kernel_check_true)

theorem part1138_4 : Segment (row1138.lightSlot flats1138 terminal1138) 4 8 :=
  combine (combine slot1138_4 slot1138_5) (combine slot1138_6 slot1138_7)

end Levine.RankThreeLowCharts
