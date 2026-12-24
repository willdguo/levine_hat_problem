import Levine.RankThreeLowCharts.Replay1475Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot1475_24 : Segment (row1475.lightSlot flats1475 terminal1475) 24 25 :=
  @segment _ 24 1 (by kernel_check_true)

private theorem slot1475_25 : Segment (row1475.lightSlot flats1475 terminal1475) 25 26 :=
  @segment _ 25 1 (by kernel_check_true)

private theorem slot1475_26 : Segment (row1475.lightSlot flats1475 terminal1475) 26 27 :=
  @segment _ 26 1 (by kernel_check_true)

private theorem slot1475_27 : Segment (row1475.lightSlot flats1475 terminal1475) 27 28 :=
  @segment _ 27 1 (by kernel_check_true)

theorem part1475_24 : Segment (row1475.lightSlot flats1475 terminal1475) 24 28 :=
  combine (combine slot1475_24 slot1475_25) (combine slot1475_26 slot1475_27)

end Levine.RankThreeLowCharts
