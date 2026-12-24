import Levine.RankThreeLowCharts.Replay1478Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot1478_20 : Segment (row1478.lightSlot flats1478 terminal1478) 20 21 :=
  @segment _ 20 1 (by kernel_check_true)

private theorem slot1478_21 : Segment (row1478.lightSlot flats1478 terminal1478) 21 22 :=
  @segment _ 21 1 (by kernel_check_true)

private theorem slot1478_22 : Segment (row1478.lightSlot flats1478 terminal1478) 22 23 :=
  @segment _ 22 1 (by kernel_check_true)

private theorem slot1478_23 : Segment (row1478.lightSlot flats1478 terminal1478) 23 24 :=
  @segment _ 23 1 (by kernel_check_true)

theorem part1478_20 : Segment (row1478.lightSlot flats1478 terminal1478) 20 24 :=
  combine (combine slot1478_20 slot1478_21) (combine slot1478_22 slot1478_23)

end Levine.RankThreeLowCharts
