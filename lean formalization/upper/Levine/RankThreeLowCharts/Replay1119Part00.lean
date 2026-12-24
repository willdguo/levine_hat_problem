import Levine.RankThreeLowCharts.Replay1119Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot1119_0 : Segment (row1119.lightSlot flats1119 terminal1119) 0 1 :=
  @segment _ 0 1 (by kernel_check_true)

private theorem slot1119_1 : Segment (row1119.lightSlot flats1119 terminal1119) 1 2 :=
  @segment _ 1 1 (by kernel_check_true)

private theorem slot1119_2 : Segment (row1119.lightSlot flats1119 terminal1119) 2 3 :=
  @segment _ 2 1 (by kernel_check_true)

private theorem slot1119_3 : Segment (row1119.lightSlot flats1119 terminal1119) 3 4 :=
  @segment _ 3 1 (by kernel_check_true)

theorem part1119_0 : Segment (row1119.lightSlot flats1119 terminal1119) 0 4 :=
  combine (combine slot1119_0 slot1119_1) (combine slot1119_2 slot1119_3)

end Levine.RankThreeLowCharts
