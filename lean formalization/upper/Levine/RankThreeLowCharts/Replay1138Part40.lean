import Levine.RankThreeLowCharts.Replay1138Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot1138_40 : Segment (row1138.lightSlot flats1138 terminal1138) 40 41 :=
  @segment _ 40 1 (by kernel_check_true)

private theorem slot1138_41 : Segment (row1138.lightSlot flats1138 terminal1138) 41 42 :=
  @segment _ 41 1 (by kernel_check_true)

private theorem slot1138_42 : Segment (row1138.lightSlot flats1138 terminal1138) 42 43 :=
  @segment _ 42 1 (by kernel_check_true)

private theorem slot1138_43 : Segment (row1138.lightSlot flats1138 terminal1138) 43 44 :=
  @segment _ 43 1 (by kernel_check_true)

theorem part1138_40 : Segment (row1138.lightSlot flats1138 terminal1138) 40 44 :=
  combine (combine slot1138_40 slot1138_41) (combine slot1138_42 slot1138_43)

end Levine.RankThreeLowCharts
