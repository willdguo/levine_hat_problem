import Levine.RankThreeLowCharts.Replay1478Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot1478_36 : Segment (row1478.lightSlot flats1478 terminal1478) 36 37 :=
  @segment _ 36 1 (by kernel_check_true)

private theorem slot1478_37 : Segment (row1478.lightSlot flats1478 terminal1478) 37 38 :=
  @segment _ 37 1 (by kernel_check_true)

private theorem slot1478_38 : Segment (row1478.lightSlot flats1478 terminal1478) 38 39 :=
  @segment _ 38 1 (by kernel_check_true)

private theorem slot1478_39 : Segment (row1478.lightSlot flats1478 terminal1478) 39 40 :=
  @segment _ 39 1 (by kernel_check_true)

theorem part1478_36 : Segment (row1478.lightSlot flats1478 terminal1478) 36 40 :=
  combine (combine slot1478_36 slot1478_37) (combine slot1478_38 slot1478_39)

end Levine.RankThreeLowCharts
