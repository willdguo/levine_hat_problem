import Levine.RankThreeLowCharts.Replay1478Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot1478_12 : Segment (row1478.lightSlot flats1478 terminal1478) 12 13 :=
  @segment _ 12 1 (by kernel_check_true)

private theorem slot1478_13 : Segment (row1478.lightSlot flats1478 terminal1478) 13 14 :=
  @segment _ 13 1 (by kernel_check_true)

private theorem slot1478_14 : Segment (row1478.lightSlot flats1478 terminal1478) 14 15 :=
  @segment _ 14 1 (by kernel_check_true)

private theorem slot1478_15 : Segment (row1478.lightSlot flats1478 terminal1478) 15 16 :=
  @segment _ 15 1 (by kernel_check_true)

theorem part1478_12 : Segment (row1478.lightSlot flats1478 terminal1478) 12 16 :=
  combine (combine slot1478_12 slot1478_13) (combine slot1478_14 slot1478_15)

end Levine.RankThreeLowCharts
