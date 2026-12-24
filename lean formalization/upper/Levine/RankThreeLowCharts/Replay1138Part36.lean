import Levine.RankThreeLowCharts.Replay1138Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot1138_36 : Segment (row1138.lightSlot flats1138 terminal1138) 36 37 :=
  @segment _ 36 1 (by kernel_check_true)

private theorem slot1138_37 : Segment (row1138.lightSlot flats1138 terminal1138) 37 38 :=
  @segment _ 37 1 (by kernel_check_true)

private theorem slot1138_38 : Segment (row1138.lightSlot flats1138 terminal1138) 38 39 :=
  @segment _ 38 1 (by kernel_check_true)

private theorem slot1138_39 : Segment (row1138.lightSlot flats1138 terminal1138) 39 40 :=
  @segment _ 39 1 (by kernel_check_true)

theorem part1138_36 : Segment (row1138.lightSlot flats1138 terminal1138) 36 40 :=
  combine (combine slot1138_36 slot1138_37) (combine slot1138_38 slot1138_39)

end Levine.RankThreeLowCharts
