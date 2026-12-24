import Levine.RankThreeLowCharts.Replay1475Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot1475_16 : Segment (row1475.lightSlot flats1475 terminal1475) 16 17 :=
  @segment _ 16 1 (by kernel_check_true)

private theorem slot1475_17 : Segment (row1475.lightSlot flats1475 terminal1475) 17 18 :=
  @segment _ 17 1 (by kernel_check_true)

private theorem slot1475_18 : Segment (row1475.lightSlot flats1475 terminal1475) 18 19 :=
  @segment _ 18 1 (by kernel_check_true)

private theorem slot1475_19 : Segment (row1475.lightSlot flats1475 terminal1475) 19 20 :=
  @segment _ 19 1 (by kernel_check_true)

theorem part1475_16 : Segment (row1475.lightSlot flats1475 terminal1475) 16 20 :=
  combine (combine slot1475_16 slot1475_17) (combine slot1475_18 slot1475_19)

end Levine.RankThreeLowCharts
