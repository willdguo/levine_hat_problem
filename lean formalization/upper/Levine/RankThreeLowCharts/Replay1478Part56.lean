import Levine.RankThreeLowCharts.Replay1478Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot1478_56 : Segment (row1478.lightSlot flats1478 terminal1478) 56 57 :=
  @segment _ 56 1 (by kernel_check_true)

private theorem slot1478_57 : Segment (row1478.lightSlot flats1478 terminal1478) 57 58 :=
  @segment _ 57 1 (by kernel_check_true)

private theorem slot1478_58 : Segment (row1478.lightSlot flats1478 terminal1478) 58 59 :=
  @segment _ 58 1 (by kernel_check_true)

private theorem slot1478_59 : Segment (row1478.lightSlot flats1478 terminal1478) 59 60 :=
  @segment _ 59 1 (by kernel_check_true)

theorem part1478_56 : Segment (row1478.lightSlot flats1478 terminal1478) 56 60 :=
  combine (combine slot1478_56 slot1478_57) (combine slot1478_58 slot1478_59)

end Levine.RankThreeLowCharts
