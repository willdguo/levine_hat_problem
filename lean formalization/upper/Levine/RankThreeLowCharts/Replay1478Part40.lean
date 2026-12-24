import Levine.RankThreeLowCharts.Replay1478Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot1478_40 : Segment (row1478.lightSlot flats1478 terminal1478) 40 41 :=
  @segment _ 40 1 (by kernel_check_true)

private theorem slot1478_41 : Segment (row1478.lightSlot flats1478 terminal1478) 41 42 :=
  @segment _ 41 1 (by kernel_check_true)

private theorem slot1478_42 : Segment (row1478.lightSlot flats1478 terminal1478) 42 43 :=
  @segment _ 42 1 (by kernel_check_true)

private theorem slot1478_43 : Segment (row1478.lightSlot flats1478 terminal1478) 43 44 :=
  @segment _ 43 1 (by kernel_check_true)

theorem part1478_40 : Segment (row1478.lightSlot flats1478 terminal1478) 40 44 :=
  combine (combine slot1478_40 slot1478_41) (combine slot1478_42 slot1478_43)

end Levine.RankThreeLowCharts
