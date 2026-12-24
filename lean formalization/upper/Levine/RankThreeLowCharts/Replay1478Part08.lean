import Levine.RankThreeLowCharts.Replay1478Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot1478_8 : Segment (row1478.lightSlot flats1478 terminal1478) 8 9 :=
  @segment _ 8 1 (by kernel_check_true)

private theorem slot1478_9 : Segment (row1478.lightSlot flats1478 terminal1478) 9 10 :=
  @segment _ 9 1 (by kernel_check_true)

private theorem slot1478_10 : Segment (row1478.lightSlot flats1478 terminal1478) 10 11 :=
  @segment _ 10 1 (by kernel_check_true)

private theorem slot1478_11 : Segment (row1478.lightSlot flats1478 terminal1478) 11 12 :=
  @segment _ 11 1 (by kernel_check_true)

theorem part1478_8 : Segment (row1478.lightSlot flats1478 terminal1478) 8 12 :=
  combine (combine slot1478_8 slot1478_9) (combine slot1478_10 slot1478_11)

end Levine.RankThreeLowCharts
