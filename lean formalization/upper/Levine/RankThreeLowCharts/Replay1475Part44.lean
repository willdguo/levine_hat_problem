import Levine.RankThreeLowCharts.Replay1475Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot1475_44 : Segment (row1475.lightSlot flats1475 terminal1475) 44 45 :=
  @segment _ 44 1 (by kernel_check_true)

private theorem slot1475_45 : Segment (row1475.lightSlot flats1475 terminal1475) 45 46 :=
  @segment _ 45 1 (by kernel_check_true)

private theorem slot1475_46 : Segment (row1475.lightSlot flats1475 terminal1475) 46 47 :=
  @segment _ 46 1 (by kernel_check_true)

private theorem slot1475_47 : Segment (row1475.lightSlot flats1475 terminal1475) 47 48 :=
  @segment _ 47 1 (by kernel_check_true)

theorem part1475_44 : Segment (row1475.lightSlot flats1475 terminal1475) 44 48 :=
  combine (combine slot1475_44 slot1475_45) (combine slot1475_46 slot1475_47)

end Levine.RankThreeLowCharts
