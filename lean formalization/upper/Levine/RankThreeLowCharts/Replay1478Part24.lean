import Levine.RankThreeLowCharts.Replay1478Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot1478_24 : Segment (row1478.lightSlot flats1478 terminal1478) 24 25 :=
  @segment _ 24 1 (by kernel_check_true)

private theorem slot1478_25 : Segment (row1478.lightSlot flats1478 terminal1478) 25 26 :=
  @segment _ 25 1 (by kernel_check_true)

private theorem slot1478_26 : Segment (row1478.lightSlot flats1478 terminal1478) 26 27 :=
  @segment _ 26 1 (by kernel_check_true)

private theorem slot1478_27 : Segment (row1478.lightSlot flats1478 terminal1478) 27 28 :=
  @segment _ 27 1 (by kernel_check_true)

theorem part1478_24 : Segment (row1478.lightSlot flats1478 terminal1478) 24 28 :=
  combine (combine slot1478_24 slot1478_25) (combine slot1478_26 slot1478_27)

end Levine.RankThreeLowCharts
