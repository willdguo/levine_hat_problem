import Levine.RankThreeLowCharts.Replay1119Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot1119_28 : Segment (row1119.lightSlot flats1119 terminal1119) 28 29 :=
  @segment _ 28 1 (by kernel_check_true)

private theorem slot1119_29 : Segment (row1119.lightSlot flats1119 terminal1119) 29 30 :=
  @segment _ 29 1 (by kernel_check_true)

private theorem slot1119_30 : Segment (row1119.lightSlot flats1119 terminal1119) 30 31 :=
  @segment _ 30 1 (by kernel_check_true)

private theorem slot1119_31 : Segment (row1119.lightSlot flats1119 terminal1119) 31 32 :=
  @segment _ 31 1 (by kernel_check_true)

theorem part1119_28 : Segment (row1119.lightSlot flats1119 terminal1119) 28 32 :=
  combine (combine slot1119_28 slot1119_29) (combine slot1119_30 slot1119_31)

end Levine.RankThreeLowCharts
