import Levine.RankThreeLowCharts.Replay1119Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot1119_44 : Segment (row1119.lightSlot flats1119 terminal1119) 44 45 :=
  @segment _ 44 1 (by kernel_check_true)

private theorem slot1119_45 : Segment (row1119.lightSlot flats1119 terminal1119) 45 46 :=
  @segment _ 45 1 (by kernel_check_true)

private theorem slot1119_46 : Segment (row1119.lightSlot flats1119 terminal1119) 46 47 :=
  @segment _ 46 1 (by kernel_check_true)

private theorem slot1119_47 : Segment (row1119.lightSlot flats1119 terminal1119) 47 48 :=
  @segment _ 47 1 (by kernel_check_true)

theorem part1119_44 : Segment (row1119.lightSlot flats1119 terminal1119) 44 48 :=
  combine (combine slot1119_44 slot1119_45) (combine slot1119_46 slot1119_47)

end Levine.RankThreeLowCharts
