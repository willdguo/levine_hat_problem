import Levine.RankThreeLowCharts.Replay1475Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot1475_4 : Segment (row1475.lightSlot flats1475 terminal1475) 4 5 :=
  @segment _ 4 1 (by kernel_check_true)

private theorem slot1475_5 : Segment (row1475.lightSlot flats1475 terminal1475) 5 6 :=
  @segment _ 5 1 (by kernel_check_true)

private theorem slot1475_6 : Segment (row1475.lightSlot flats1475 terminal1475) 6 7 :=
  @segment _ 6 1 (by kernel_check_true)

private theorem slot1475_7 : Segment (row1475.lightSlot flats1475 terminal1475) 7 8 :=
  @segment _ 7 1 (by kernel_check_true)

theorem part1475_4 : Segment (row1475.lightSlot flats1475 terminal1475) 4 8 :=
  combine (combine slot1475_4 slot1475_5) (combine slot1475_6 slot1475_7)

end Levine.RankThreeLowCharts
