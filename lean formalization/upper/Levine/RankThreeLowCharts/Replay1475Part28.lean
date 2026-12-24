import Levine.RankThreeLowCharts.Replay1475Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot1475_28 : Segment (row1475.lightSlot flats1475 terminal1475) 28 29 :=
  @segment _ 28 1 (by kernel_check_true)

private theorem slot1475_29 : Segment (row1475.lightSlot flats1475 terminal1475) 29 30 :=
  @segment _ 29 1 (by kernel_check_true)

private theorem slot1475_30 : Segment (row1475.lightSlot flats1475 terminal1475) 30 31 :=
  @segment _ 30 1 (by kernel_check_true)

private theorem slot1475_31 : Segment (row1475.lightSlot flats1475 terminal1475) 31 32 :=
  @segment _ 31 1 (by kernel_check_true)

theorem part1475_28 : Segment (row1475.lightSlot flats1475 terminal1475) 28 32 :=
  combine (combine slot1475_28 slot1475_29) (combine slot1475_30 slot1475_31)

end Levine.RankThreeLowCharts
