import Levine.RankThreeLowCharts.Replay1138Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot1138_16 : Segment (row1138.lightSlot flats1138 terminal1138) 16 17 :=
  @segment _ 16 1 (by kernel_check_true)

private theorem slot1138_17 : Segment (row1138.lightSlot flats1138 terminal1138) 17 18 :=
  @segment _ 17 1 (by kernel_check_true)

private theorem slot1138_18 : Segment (row1138.lightSlot flats1138 terminal1138) 18 19 :=
  @segment _ 18 1 (by kernel_check_true)

private theorem slot1138_19 : Segment (row1138.lightSlot flats1138 terminal1138) 19 20 :=
  @segment _ 19 1 (by kernel_check_true)

theorem part1138_16 : Segment (row1138.lightSlot flats1138 terminal1138) 16 20 :=
  combine (combine slot1138_16 slot1138_17) (combine slot1138_18 slot1138_19)

end Levine.RankThreeLowCharts
