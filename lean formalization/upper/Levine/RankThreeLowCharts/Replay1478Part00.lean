import Levine.RankThreeLowCharts.Replay1478Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot1478_0 : Segment (row1478.lightSlot flats1478 terminal1478) 0 1 :=
  @segment _ 0 1 (by kernel_check_true)

private theorem slot1478_1 : Segment (row1478.lightSlot flats1478 terminal1478) 1 2 :=
  @segment _ 1 1 (by kernel_check_true)

private theorem slot1478_2 : Segment (row1478.lightSlot flats1478 terminal1478) 2 3 :=
  @segment _ 2 1 (by kernel_check_true)

private theorem slot1478_3 : Segment (row1478.lightSlot flats1478 terminal1478) 3 4 :=
  @segment _ 3 1 (by kernel_check_true)

theorem part1478_0 : Segment (row1478.lightSlot flats1478 terminal1478) 0 4 :=
  combine (combine slot1478_0 slot1478_1) (combine slot1478_2 slot1478_3)

end Levine.RankThreeLowCharts
