import Levine.RankThreeLowCharts.Replay1475Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot1475_40 : Segment (row1475.lightSlot flats1475 terminal1475) 40 41 :=
  @segment _ 40 1 (by kernel_check_true)

private theorem slot1475_41 : Segment (row1475.lightSlot flats1475 terminal1475) 41 42 :=
  @segment _ 41 1 (by kernel_check_true)

private theorem slot1475_42 : Segment (row1475.lightSlot flats1475 terminal1475) 42 43 :=
  @segment _ 42 1 (by kernel_check_true)

private theorem slot1475_43 : Segment (row1475.lightSlot flats1475 terminal1475) 43 44 :=
  @segment _ 43 1 (by kernel_check_true)

theorem part1475_40 : Segment (row1475.lightSlot flats1475 terminal1475) 40 44 :=
  combine (combine slot1475_40 slot1475_41) (combine slot1475_42 slot1475_43)

end Levine.RankThreeLowCharts
