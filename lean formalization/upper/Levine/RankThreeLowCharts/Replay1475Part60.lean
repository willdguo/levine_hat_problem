import Levine.RankThreeLowCharts.Replay1475Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot1475_60 : Segment (row1475.lightSlot flats1475 terminal1475) 60 61 :=
  @segment _ 60 1 (by kernel_check_true)

private theorem slot1475_61 : Segment (row1475.lightSlot flats1475 terminal1475) 61 62 :=
  @segment _ 61 1 (by kernel_check_true)

private theorem slot1475_62 : Segment (row1475.lightSlot flats1475 terminal1475) 62 63 :=
  @segment _ 62 1 (by kernel_check_true)

private theorem slot1475_63 : Segment (row1475.lightSlot flats1475 terminal1475) 63 64 :=
  @segment _ 63 1 (by kernel_check_true)

theorem part1475_60 : Segment (row1475.lightSlot flats1475 terminal1475) 60 64 :=
  combine (combine slot1475_60 slot1475_61) (combine slot1475_62 slot1475_63)

end Levine.RankThreeLowCharts
