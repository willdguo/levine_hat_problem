import Levine.RankThreeLowCharts.Replay1475Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot1475_52 : Segment (row1475.lightSlot flats1475 terminal1475) 52 53 :=
  @segment _ 52 1 (by kernel_check_true)

private theorem slot1475_53 : Segment (row1475.lightSlot flats1475 terminal1475) 53 54 :=
  @segment _ 53 1 (by kernel_check_true)

private theorem slot1475_54 : Segment (row1475.lightSlot flats1475 terminal1475) 54 55 :=
  @segment _ 54 1 (by kernel_check_true)

private theorem slot1475_55 : Segment (row1475.lightSlot flats1475 terminal1475) 55 56 :=
  @segment _ 55 1 (by kernel_check_true)

theorem part1475_52 : Segment (row1475.lightSlot flats1475 terminal1475) 52 56 :=
  combine (combine slot1475_52 slot1475_53) (combine slot1475_54 slot1475_55)

end Levine.RankThreeLowCharts
