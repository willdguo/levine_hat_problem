import Levine.RankThreeLowCharts.Replay1138Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot1138_44 : Segment (row1138.lightSlot flats1138 terminal1138) 44 45 :=
  @segment _ 44 1 (by kernel_check_true)

private theorem slot1138_45 : Segment (row1138.lightSlot flats1138 terminal1138) 45 46 :=
  @segment _ 45 1 (by kernel_check_true)

private theorem slot1138_46 : Segment (row1138.lightSlot flats1138 terminal1138) 46 47 :=
  @segment _ 46 1 (by kernel_check_true)

private theorem slot1138_47 : Segment (row1138.lightSlot flats1138 terminal1138) 47 48 :=
  @segment _ 47 1 (by kernel_check_true)

theorem part1138_44 : Segment (row1138.lightSlot flats1138 terminal1138) 44 48 :=
  combine (combine slot1138_44 slot1138_45) (combine slot1138_46 slot1138_47)

end Levine.RankThreeLowCharts
