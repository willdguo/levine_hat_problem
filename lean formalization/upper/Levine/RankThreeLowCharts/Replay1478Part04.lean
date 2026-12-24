import Levine.RankThreeLowCharts.Replay1478Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot1478_4 : Segment (row1478.lightSlot flats1478 terminal1478) 4 5 :=
  @segment _ 4 1 (by kernel_check_true)

private theorem slot1478_5 : Segment (row1478.lightSlot flats1478 terminal1478) 5 6 :=
  @segment _ 5 1 (by kernel_check_true)

private theorem slot1478_6 : Segment (row1478.lightSlot flats1478 terminal1478) 6 7 :=
  @segment _ 6 1 (by kernel_check_true)

private theorem slot1478_7 : Segment (row1478.lightSlot flats1478 terminal1478) 7 8 :=
  @segment _ 7 1 (by kernel_check_true)

theorem part1478_4 : Segment (row1478.lightSlot flats1478 terminal1478) 4 8 :=
  combine (combine slot1478_4 slot1478_5) (combine slot1478_6 slot1478_7)

end Levine.RankThreeLowCharts
