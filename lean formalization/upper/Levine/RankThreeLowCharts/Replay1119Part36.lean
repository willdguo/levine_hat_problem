import Levine.RankThreeLowCharts.Replay1119Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot1119_36 : Segment (row1119.lightSlot flats1119 terminal1119) 36 37 :=
  @segment _ 36 1 (by kernel_check_true)

private theorem slot1119_37 : Segment (row1119.lightSlot flats1119 terminal1119) 37 38 :=
  @segment _ 37 1 (by kernel_check_true)

private theorem slot1119_38 : Segment (row1119.lightSlot flats1119 terminal1119) 38 39 :=
  @segment _ 38 1 (by kernel_check_true)

private theorem slot1119_39 : Segment (row1119.lightSlot flats1119 terminal1119) 39 40 :=
  @segment _ 39 1 (by kernel_check_true)

theorem part1119_36 : Segment (row1119.lightSlot flats1119 terminal1119) 36 40 :=
  combine (combine slot1119_36 slot1119_37) (combine slot1119_38 slot1119_39)

end Levine.RankThreeLowCharts
