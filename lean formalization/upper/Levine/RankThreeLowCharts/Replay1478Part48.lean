import Levine.RankThreeLowCharts.Replay1478Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot1478_48 : Segment (row1478.lightSlot flats1478 terminal1478) 48 49 :=
  @segment _ 48 1 (by kernel_check_true)

private theorem slot1478_49 : Segment (row1478.lightSlot flats1478 terminal1478) 49 50 :=
  @segment _ 49 1 (by kernel_check_true)

private theorem slot1478_50 : Segment (row1478.lightSlot flats1478 terminal1478) 50 51 :=
  @segment _ 50 1 (by kernel_check_true)

private theorem slot1478_51 : Segment (row1478.lightSlot flats1478 terminal1478) 51 52 :=
  @segment _ 51 1 (by kernel_check_true)

theorem part1478_48 : Segment (row1478.lightSlot flats1478 terminal1478) 48 52 :=
  combine (combine slot1478_48 slot1478_49) (combine slot1478_50 slot1478_51)

end Levine.RankThreeLowCharts
