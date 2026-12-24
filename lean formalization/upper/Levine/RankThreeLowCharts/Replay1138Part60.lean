import Levine.RankThreeLowCharts.Replay1138Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot1138_60 : Segment (row1138.lightSlot flats1138 terminal1138) 60 61 :=
  @segment _ 60 1 (by kernel_check_true)

private theorem slot1138_61 : Segment (row1138.lightSlot flats1138 terminal1138) 61 62 :=
  @segment _ 61 1 (by kernel_check_true)

private theorem slot1138_62 : Segment (row1138.lightSlot flats1138 terminal1138) 62 63 :=
  @segment _ 62 1 (by kernel_check_true)

private theorem slot1138_63 : Segment (row1138.lightSlot flats1138 terminal1138) 63 64 :=
  @segment _ 63 1 (by kernel_check_true)

theorem part1138_60 : Segment (row1138.lightSlot flats1138 terminal1138) 60 64 :=
  combine (combine slot1138_60 slot1138_61) (combine slot1138_62 slot1138_63)

end Levine.RankThreeLowCharts
