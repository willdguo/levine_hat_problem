import Levine.RankThreeLowCharts.Replay1119Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot1119_8 : Segment (row1119.lightSlot flats1119 terminal1119) 8 9 :=
  @segment _ 8 1 (by kernel_check_true)

private theorem slot1119_9 : Segment (row1119.lightSlot flats1119 terminal1119) 9 10 :=
  @segment _ 9 1 (by kernel_check_true)

private theorem slot1119_10 : Segment (row1119.lightSlot flats1119 terminal1119) 10 11 :=
  @segment _ 10 1 (by kernel_check_true)

private theorem slot1119_11 : Segment (row1119.lightSlot flats1119 terminal1119) 11 12 :=
  @segment _ 11 1 (by kernel_check_true)

theorem part1119_8 : Segment (row1119.lightSlot flats1119 terminal1119) 8 12 :=
  combine (combine slot1119_8 slot1119_9) (combine slot1119_10 slot1119_11)

end Levine.RankThreeLowCharts
