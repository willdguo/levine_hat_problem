import Levine.RankThreeLowCharts.Replay1475Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot1475_8 : Segment (row1475.lightSlot flats1475 terminal1475) 8 9 :=
  @segment _ 8 1 (by kernel_check_true)

private theorem slot1475_9 : Segment (row1475.lightSlot flats1475 terminal1475) 9 10 :=
  @segment _ 9 1 (by kernel_check_true)

private theorem slot1475_10 : Segment (row1475.lightSlot flats1475 terminal1475) 10 11 :=
  @segment _ 10 1 (by kernel_check_true)

private theorem slot1475_11 : Segment (row1475.lightSlot flats1475 terminal1475) 11 12 :=
  @segment _ 11 1 (by kernel_check_true)

theorem part1475_8 : Segment (row1475.lightSlot flats1475 terminal1475) 8 12 :=
  combine (combine slot1475_8 slot1475_9) (combine slot1475_10 slot1475_11)

end Levine.RankThreeLowCharts
