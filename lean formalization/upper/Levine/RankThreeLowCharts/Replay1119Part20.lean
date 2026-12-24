import Levine.RankThreeLowCharts.Replay1119Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot1119_20 : Segment (row1119.lightSlot flats1119 terminal1119) 20 21 :=
  @segment _ 20 1 (by kernel_check_true)

private theorem slot1119_21 : Segment (row1119.lightSlot flats1119 terminal1119) 21 22 :=
  @segment _ 21 1 (by kernel_check_true)

private theorem slot1119_22 : Segment (row1119.lightSlot flats1119 terminal1119) 22 23 :=
  @segment _ 22 1 (by kernel_check_true)

private theorem slot1119_23 : Segment (row1119.lightSlot flats1119 terminal1119) 23 24 :=
  @segment _ 23 1 (by kernel_check_true)

theorem part1119_20 : Segment (row1119.lightSlot flats1119 terminal1119) 20 24 :=
  combine (combine slot1119_20 slot1119_21) (combine slot1119_22 slot1119_23)

end Levine.RankThreeLowCharts
