import Levine.RankThreeLowCharts.Replay1119Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot1119_56 : Segment (row1119.lightSlot flats1119 terminal1119) 56 57 :=
  @segment _ 56 1 (by kernel_check_true)

private theorem slot1119_57 : Segment (row1119.lightSlot flats1119 terminal1119) 57 58 :=
  @segment _ 57 1 (by kernel_check_true)

private theorem slot1119_58 : Segment (row1119.lightSlot flats1119 terminal1119) 58 59 :=
  @segment _ 58 1 (by kernel_check_true)

private theorem slot1119_59 : Segment (row1119.lightSlot flats1119 terminal1119) 59 60 :=
  @segment _ 59 1 (by kernel_check_true)

theorem part1119_56 : Segment (row1119.lightSlot flats1119 terminal1119) 56 60 :=
  combine (combine slot1119_56 slot1119_57) (combine slot1119_58 slot1119_59)

end Levine.RankThreeLowCharts
