import Levine.RankThreeLowCharts.Replay1475Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot1475_20 : Segment (row1475.lightSlot flats1475 terminal1475) 20 21 :=
  @segment _ 20 1 (by kernel_check_true)

private theorem slot1475_21 : Segment (row1475.lightSlot flats1475 terminal1475) 21 22 :=
  @segment _ 21 1 (by kernel_check_true)

private theorem slot1475_22 : Segment (row1475.lightSlot flats1475 terminal1475) 22 23 :=
  @segment _ 22 1 (by kernel_check_true)

private theorem slot1475_23 : Segment (row1475.lightSlot flats1475 terminal1475) 23 24 :=
  @segment _ 23 1 (by kernel_check_true)

theorem part1475_20 : Segment (row1475.lightSlot flats1475 terminal1475) 20 24 :=
  combine (combine slot1475_20 slot1475_21) (combine slot1475_22 slot1475_23)

end Levine.RankThreeLowCharts
