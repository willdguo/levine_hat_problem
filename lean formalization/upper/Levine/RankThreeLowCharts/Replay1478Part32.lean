import Levine.RankThreeLowCharts.Replay1478Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot1478_32 : Segment (row1478.lightSlot flats1478 terminal1478) 32 33 :=
  @segment _ 32 1 (by kernel_check_true)

private theorem slot1478_33 : Segment (row1478.lightSlot flats1478 terminal1478) 33 34 :=
  @segment _ 33 1 (by kernel_check_true)

private theorem slot1478_34 : Segment (row1478.lightSlot flats1478 terminal1478) 34 35 :=
  @segment _ 34 1 (by kernel_check_true)

private theorem slot1478_35 : Segment (row1478.lightSlot flats1478 terminal1478) 35 36 :=
  @segment _ 35 1 (by kernel_check_true)

theorem part1478_32 : Segment (row1478.lightSlot flats1478 terminal1478) 32 36 :=
  combine (combine slot1478_32 slot1478_33) (combine slot1478_34 slot1478_35)

end Levine.RankThreeLowCharts
