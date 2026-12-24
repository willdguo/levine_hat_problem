import Levine.RankThreeLowCharts.Replay1475Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot1475_0 : Segment (row1475.lightSlot flats1475 terminal1475) 0 1 :=
  @segment _ 0 1 (by kernel_check_true)

private theorem slot1475_1 : Segment (row1475.lightSlot flats1475 terminal1475) 1 2 :=
  @segment _ 1 1 (by kernel_check_true)

private theorem slot1475_2 : Segment (row1475.lightSlot flats1475 terminal1475) 2 3 :=
  @segment _ 2 1 (by kernel_check_true)

private theorem slot1475_3 : Segment (row1475.lightSlot flats1475 terminal1475) 3 4 :=
  @segment _ 3 1 (by kernel_check_true)

theorem part1475_0 : Segment (row1475.lightSlot flats1475 terminal1475) 0 4 :=
  combine (combine slot1475_0 slot1475_1) (combine slot1475_2 slot1475_3)

end Levine.RankThreeLowCharts
