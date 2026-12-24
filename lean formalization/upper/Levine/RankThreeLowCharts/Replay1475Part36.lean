import Levine.RankThreeLowCharts.Replay1475Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot1475_36 : Segment (row1475.lightSlot flats1475 terminal1475) 36 37 :=
  @segment _ 36 1 (by kernel_check_true)

private theorem slot1475_37 : Segment (row1475.lightSlot flats1475 terminal1475) 37 38 :=
  @segment _ 37 1 (by kernel_check_true)

private theorem slot1475_38 : Segment (row1475.lightSlot flats1475 terminal1475) 38 39 :=
  @segment _ 38 1 (by kernel_check_true)

private theorem slot1475_39 : Segment (row1475.lightSlot flats1475 terminal1475) 39 40 :=
  @segment _ 39 1 (by kernel_check_true)

theorem part1475_36 : Segment (row1475.lightSlot flats1475 terminal1475) 36 40 :=
  combine (combine slot1475_36 slot1475_37) (combine slot1475_38 slot1475_39)

end Levine.RankThreeLowCharts
