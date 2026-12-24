import Levine.RankThreeLowCharts.Replay1119Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot1119_60 : Segment (row1119.lightSlot flats1119 terminal1119) 60 61 :=
  @segment _ 60 1 (by kernel_check_true)

private theorem slot1119_61 : Segment (row1119.lightSlot flats1119 terminal1119) 61 62 :=
  @segment _ 61 1 (by kernel_check_true)

private theorem slot1119_62 : Segment (row1119.lightSlot flats1119 terminal1119) 62 63 :=
  @segment _ 62 1 (by kernel_check_true)

private theorem slot1119_63 : Segment (row1119.lightSlot flats1119 terminal1119) 63 64 :=
  @segment _ 63 1 (by kernel_check_true)

theorem part1119_60 : Segment (row1119.lightSlot flats1119 terminal1119) 60 64 :=
  combine (combine slot1119_60 slot1119_61) (combine slot1119_62 slot1119_63)

end Levine.RankThreeLowCharts
