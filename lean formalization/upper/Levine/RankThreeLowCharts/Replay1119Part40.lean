import Levine.RankThreeLowCharts.Replay1119Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot1119_40 : Segment (row1119.lightSlot flats1119 terminal1119) 40 41 :=
  @segment _ 40 1 (by kernel_check_true)

private theorem slot1119_41 : Segment (row1119.lightSlot flats1119 terminal1119) 41 42 :=
  @segment _ 41 1 (by kernel_check_true)

private theorem slot1119_42 : Segment (row1119.lightSlot flats1119 terminal1119) 42 43 :=
  @segment _ 42 1 (by kernel_check_true)

private theorem slot1119_43 : Segment (row1119.lightSlot flats1119 terminal1119) 43 44 :=
  @segment _ 43 1 (by kernel_check_true)

theorem part1119_40 : Segment (row1119.lightSlot flats1119 terminal1119) 40 44 :=
  combine (combine slot1119_40 slot1119_41) (combine slot1119_42 slot1119_43)

end Levine.RankThreeLowCharts
