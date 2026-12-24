import Levine.RankThreeLowCharts.Replay1119Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot1119_4 : Segment (row1119.lightSlot flats1119 terminal1119) 4 5 :=
  @segment _ 4 1 (by kernel_check_true)

private theorem slot1119_5 : Segment (row1119.lightSlot flats1119 terminal1119) 5 6 :=
  @segment _ 5 1 (by kernel_check_true)

private theorem slot1119_6 : Segment (row1119.lightSlot flats1119 terminal1119) 6 7 :=
  @segment _ 6 1 (by kernel_check_true)

private theorem slot1119_7 : Segment (row1119.lightSlot flats1119 terminal1119) 7 8 :=
  @segment _ 7 1 (by kernel_check_true)

theorem part1119_4 : Segment (row1119.lightSlot flats1119 terminal1119) 4 8 :=
  combine (combine slot1119_4 slot1119_5) (combine slot1119_6 slot1119_7)

end Levine.RankThreeLowCharts
