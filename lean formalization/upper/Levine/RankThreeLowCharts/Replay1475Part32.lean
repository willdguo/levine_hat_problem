import Levine.RankThreeLowCharts.Replay1475Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot1475_32 : Segment (row1475.lightSlot flats1475 terminal1475) 32 33 :=
  @segment _ 32 1 (by kernel_check_true)

private theorem slot1475_33 : Segment (row1475.lightSlot flats1475 terminal1475) 33 34 :=
  @segment _ 33 1 (by kernel_check_true)

private theorem slot1475_34 : Segment (row1475.lightSlot flats1475 terminal1475) 34 35 :=
  @segment _ 34 1 (by kernel_check_true)

private theorem slot1475_35 : Segment (row1475.lightSlot flats1475 terminal1475) 35 36 :=
  @segment _ 35 1 (by kernel_check_true)

theorem part1475_32 : Segment (row1475.lightSlot flats1475 terminal1475) 32 36 :=
  combine (combine slot1475_32 slot1475_33) (combine slot1475_34 slot1475_35)

end Levine.RankThreeLowCharts
