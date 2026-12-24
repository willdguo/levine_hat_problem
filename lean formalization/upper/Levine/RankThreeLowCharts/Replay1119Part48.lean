import Levine.RankThreeLowCharts.Replay1119Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot1119_48 : Segment (row1119.lightSlot flats1119 terminal1119) 48 49 :=
  @segment _ 48 1 (by kernel_check_true)

private theorem slot1119_49 : Segment (row1119.lightSlot flats1119 terminal1119) 49 50 :=
  @segment _ 49 1 (by kernel_check_true)

private theorem slot1119_50 : Segment (row1119.lightSlot flats1119 terminal1119) 50 51 :=
  @segment _ 50 1 (by kernel_check_true)

private theorem slot1119_51 : Segment (row1119.lightSlot flats1119 terminal1119) 51 52 :=
  @segment _ 51 1 (by kernel_check_true)

theorem part1119_48 : Segment (row1119.lightSlot flats1119 terminal1119) 48 52 :=
  combine (combine slot1119_48 slot1119_49) (combine slot1119_50 slot1119_51)

end Levine.RankThreeLowCharts
