import Levine.RankThreeLowCharts.Replay1119Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot1119_52 : Segment (row1119.lightSlot flats1119 terminal1119) 52 53 :=
  @segment _ 52 1 (by kernel_check_true)

private theorem slot1119_53 : Segment (row1119.lightSlot flats1119 terminal1119) 53 54 :=
  @segment _ 53 1 (by kernel_check_true)

private theorem slot1119_54 : Segment (row1119.lightSlot flats1119 terminal1119) 54 55 :=
  @segment _ 54 1 (by kernel_check_true)

private theorem slot1119_55 : Segment (row1119.lightSlot flats1119 terminal1119) 55 56 :=
  @segment _ 55 1 (by kernel_check_true)

theorem part1119_52 : Segment (row1119.lightSlot flats1119 terminal1119) 52 56 :=
  combine (combine slot1119_52 slot1119_53) (combine slot1119_54 slot1119_55)

end Levine.RankThreeLowCharts
