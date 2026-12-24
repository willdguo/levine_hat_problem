import Levine.RankThreeLowCharts.Replay1475Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot1475_12 : Segment (row1475.lightSlot flats1475 terminal1475) 12 13 :=
  @segment _ 12 1 (by kernel_check_true)

private theorem slot1475_13 : Segment (row1475.lightSlot flats1475 terminal1475) 13 14 :=
  @segment _ 13 1 (by kernel_check_true)

private theorem slot1475_14 : Segment (row1475.lightSlot flats1475 terminal1475) 14 15 :=
  @segment _ 14 1 (by kernel_check_true)

private theorem slot1475_15 : Segment (row1475.lightSlot flats1475 terminal1475) 15 16 :=
  @segment _ 15 1 (by kernel_check_true)

theorem part1475_12 : Segment (row1475.lightSlot flats1475 terminal1475) 12 16 :=
  combine (combine slot1475_12 slot1475_13) (combine slot1475_14 slot1475_15)

end Levine.RankThreeLowCharts
