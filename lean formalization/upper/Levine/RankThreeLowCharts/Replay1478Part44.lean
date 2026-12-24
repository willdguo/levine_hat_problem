import Levine.RankThreeLowCharts.Replay1478Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot1478_44 : Segment (row1478.lightSlot flats1478 terminal1478) 44 45 :=
  @segment _ 44 1 (by kernel_check_true)

private theorem slot1478_45 : Segment (row1478.lightSlot flats1478 terminal1478) 45 46 :=
  @segment _ 45 1 (by kernel_check_true)

private theorem slot1478_46 : Segment (row1478.lightSlot flats1478 terminal1478) 46 47 :=
  @segment _ 46 1 (by kernel_check_true)

private theorem slot1478_47 : Segment (row1478.lightSlot flats1478 terminal1478) 47 48 :=
  @segment _ 47 1 (by kernel_check_true)

theorem part1478_44 : Segment (row1478.lightSlot flats1478 terminal1478) 44 48 :=
  combine (combine slot1478_44 slot1478_45) (combine slot1478_46 slot1478_47)

end Levine.RankThreeLowCharts
