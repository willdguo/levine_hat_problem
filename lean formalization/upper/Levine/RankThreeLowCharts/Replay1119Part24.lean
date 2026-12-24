import Levine.RankThreeLowCharts.Replay1119Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot1119_24 : Segment (row1119.lightSlot flats1119 terminal1119) 24 25 :=
  @segment _ 24 1 (by kernel_check_true)

private theorem slot1119_25 : Segment (row1119.lightSlot flats1119 terminal1119) 25 26 :=
  @segment _ 25 1 (by kernel_check_true)

private theorem slot1119_26 : Segment (row1119.lightSlot flats1119 terminal1119) 26 27 :=
  @segment _ 26 1 (by kernel_check_true)

private theorem slot1119_27 : Segment (row1119.lightSlot flats1119 terminal1119) 27 28 :=
  @segment _ 27 1 (by kernel_check_true)

theorem part1119_24 : Segment (row1119.lightSlot flats1119 terminal1119) 24 28 :=
  combine (combine slot1119_24 slot1119_25) (combine slot1119_26 slot1119_27)

end Levine.RankThreeLowCharts
