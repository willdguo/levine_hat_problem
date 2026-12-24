import Levine.RankThreeLowCharts.Replay1475Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot1475_56 : Segment (row1475.lightSlot flats1475 terminal1475) 56 57 :=
  @segment _ 56 1 (by kernel_check_true)

private theorem slot1475_57 : Segment (row1475.lightSlot flats1475 terminal1475) 57 58 :=
  @segment _ 57 1 (by kernel_check_true)

private theorem slot1475_58 : Segment (row1475.lightSlot flats1475 terminal1475) 58 59 :=
  @segment _ 58 1 (by kernel_check_true)

private theorem slot1475_59 : Segment (row1475.lightSlot flats1475 terminal1475) 59 60 :=
  @segment _ 59 1 (by kernel_check_true)

theorem part1475_56 : Segment (row1475.lightSlot flats1475 terminal1475) 56 60 :=
  combine (combine slot1475_56 slot1475_57) (combine slot1475_58 slot1475_59)

end Levine.RankThreeLowCharts
