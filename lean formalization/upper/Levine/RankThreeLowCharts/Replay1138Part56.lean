import Levine.RankThreeLowCharts.Replay1138Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot1138_56 : Segment (row1138.lightSlot flats1138 terminal1138) 56 57 :=
  @segment _ 56 1 (by kernel_check_true)

private theorem slot1138_57 : Segment (row1138.lightSlot flats1138 terminal1138) 57 58 :=
  @segment _ 57 1 (by kernel_check_true)

private theorem slot1138_58 : Segment (row1138.lightSlot flats1138 terminal1138) 58 59 :=
  @segment _ 58 1 (by kernel_check_true)

private theorem slot1138_59 : Segment (row1138.lightSlot flats1138 terminal1138) 59 60 :=
  @segment _ 59 1 (by kernel_check_true)

theorem part1138_56 : Segment (row1138.lightSlot flats1138 terminal1138) 56 60 :=
  combine (combine slot1138_56 slot1138_57) (combine slot1138_58 slot1138_59)

end Levine.RankThreeLowCharts
