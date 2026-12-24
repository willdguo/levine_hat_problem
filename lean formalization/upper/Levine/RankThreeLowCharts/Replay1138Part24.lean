import Levine.RankThreeLowCharts.Replay1138Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot1138_24 : Segment (row1138.lightSlot flats1138 terminal1138) 24 25 :=
  @segment _ 24 1 (by kernel_check_true)

private theorem slot1138_25 : Segment (row1138.lightSlot flats1138 terminal1138) 25 26 :=
  @segment _ 25 1 (by kernel_check_true)

private theorem slot1138_26 : Segment (row1138.lightSlot flats1138 terminal1138) 26 27 :=
  @segment _ 26 1 (by kernel_check_true)

private theorem slot1138_27 : Segment (row1138.lightSlot flats1138 terminal1138) 27 28 :=
  @segment _ 27 1 (by kernel_check_true)

theorem part1138_24 : Segment (row1138.lightSlot flats1138 terminal1138) 24 28 :=
  combine (combine slot1138_24 slot1138_25) (combine slot1138_26 slot1138_27)

end Levine.RankThreeLowCharts
