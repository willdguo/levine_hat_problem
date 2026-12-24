import Levine.RankThreeLowCharts.Replay1119Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot1119_16 : Segment (row1119.lightSlot flats1119 terminal1119) 16 17 :=
  @segment _ 16 1 (by kernel_check_true)

private theorem slot1119_17 : Segment (row1119.lightSlot flats1119 terminal1119) 17 18 :=
  @segment _ 17 1 (by kernel_check_true)

private theorem slot1119_18 : Segment (row1119.lightSlot flats1119 terminal1119) 18 19 :=
  @segment _ 18 1 (by kernel_check_true)

private theorem slot1119_19 : Segment (row1119.lightSlot flats1119 terminal1119) 19 20 :=
  @segment _ 19 1 (by kernel_check_true)

theorem part1119_16 : Segment (row1119.lightSlot flats1119 terminal1119) 16 20 :=
  combine (combine slot1119_16 slot1119_17) (combine slot1119_18 slot1119_19)

end Levine.RankThreeLowCharts
