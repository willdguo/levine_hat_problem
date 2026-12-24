import Levine.RankThreeLowCharts.Replay1138Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot1138_48 : Segment (row1138.lightSlot flats1138 terminal1138) 48 49 :=
  @segment _ 48 1 (by kernel_check_true)

private theorem slot1138_49 : Segment (row1138.lightSlot flats1138 terminal1138) 49 50 :=
  @segment _ 49 1 (by kernel_check_true)

private theorem slot1138_50 : Segment (row1138.lightSlot flats1138 terminal1138) 50 51 :=
  @segment _ 50 1 (by kernel_check_true)

private theorem slot1138_51 : Segment (row1138.lightSlot flats1138 terminal1138) 51 52 :=
  @segment _ 51 1 (by kernel_check_true)

theorem part1138_48 : Segment (row1138.lightSlot flats1138 terminal1138) 48 52 :=
  combine (combine slot1138_48 slot1138_49) (combine slot1138_50 slot1138_51)

end Levine.RankThreeLowCharts
