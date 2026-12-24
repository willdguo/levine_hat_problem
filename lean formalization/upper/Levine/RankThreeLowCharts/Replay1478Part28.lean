import Levine.RankThreeLowCharts.Replay1478Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot1478_28 : Segment (row1478.lightSlot flats1478 terminal1478) 28 29 :=
  @segment _ 28 1 (by kernel_check_true)

private theorem slot1478_29 : Segment (row1478.lightSlot flats1478 terminal1478) 29 30 :=
  @segment _ 29 1 (by kernel_check_true)

private theorem slot1478_30 : Segment (row1478.lightSlot flats1478 terminal1478) 30 31 :=
  @segment _ 30 1 (by kernel_check_true)

private theorem slot1478_31 : Segment (row1478.lightSlot flats1478 terminal1478) 31 32 :=
  @segment _ 31 1 (by kernel_check_true)

theorem part1478_28 : Segment (row1478.lightSlot flats1478 terminal1478) 28 32 :=
  combine (combine slot1478_28 slot1478_29) (combine slot1478_30 slot1478_31)

end Levine.RankThreeLowCharts
