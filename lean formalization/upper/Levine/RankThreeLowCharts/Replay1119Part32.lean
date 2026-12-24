import Levine.RankThreeLowCharts.Replay1119Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot1119_32 : Segment (row1119.lightSlot flats1119 terminal1119) 32 33 :=
  @segment _ 32 1 (by kernel_check_true)

private theorem slot1119_33 : Segment (row1119.lightSlot flats1119 terminal1119) 33 34 :=
  @segment _ 33 1 (by kernel_check_true)

private theorem slot1119_34 : Segment (row1119.lightSlot flats1119 terminal1119) 34 35 :=
  @segment _ 34 1 (by kernel_check_true)

private theorem slot1119_35 : Segment (row1119.lightSlot flats1119 terminal1119) 35 36 :=
  @segment _ 35 1 (by kernel_check_true)

theorem part1119_32 : Segment (row1119.lightSlot flats1119 terminal1119) 32 36 :=
  combine (combine slot1119_32 slot1119_33) (combine slot1119_34 slot1119_35)

end Levine.RankThreeLowCharts
