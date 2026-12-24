import Levine.RankThreeLowCharts.Replay1478Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot1478_16 : Segment (row1478.lightSlot flats1478 terminal1478) 16 17 :=
  @segment _ 16 1 (by kernel_check_true)

private theorem slot1478_17 : Segment (row1478.lightSlot flats1478 terminal1478) 17 18 :=
  @segment _ 17 1 (by kernel_check_true)

private theorem slot1478_18 : Segment (row1478.lightSlot flats1478 terminal1478) 18 19 :=
  @segment _ 18 1 (by kernel_check_true)

private theorem slot1478_19 : Segment (row1478.lightSlot flats1478 terminal1478) 19 20 :=
  @segment _ 19 1 (by kernel_check_true)

theorem part1478_16 : Segment (row1478.lightSlot flats1478 terminal1478) 16 20 :=
  combine (combine slot1478_16 slot1478_17) (combine slot1478_18 slot1478_19)

end Levine.RankThreeLowCharts
