import Levine.RankThreeLowCharts.Replay1119Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot1119_12 : Segment (row1119.lightSlot flats1119 terminal1119) 12 13 :=
  @segment _ 12 1 (by kernel_check_true)

private theorem slot1119_13 : Segment (row1119.lightSlot flats1119 terminal1119) 13 14 :=
  @segment _ 13 1 (by kernel_check_true)

private theorem slot1119_14 : Segment (row1119.lightSlot flats1119 terminal1119) 14 15 :=
  @segment _ 14 1 (by kernel_check_true)

private theorem slot1119_15 : Segment (row1119.lightSlot flats1119 terminal1119) 15 16 :=
  @segment _ 15 1 (by kernel_check_true)

theorem part1119_12 : Segment (row1119.lightSlot flats1119 terminal1119) 12 16 :=
  combine (combine slot1119_12 slot1119_13) (combine slot1119_14 slot1119_15)

end Levine.RankThreeLowCharts
