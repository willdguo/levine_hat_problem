import Levine.RankThreeLowCharts.Replay1478Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot1478_60 : Segment (row1478.lightSlot flats1478 terminal1478) 60 61 :=
  @segment _ 60 1 (by kernel_check_true)

private theorem slot1478_61 : Segment (row1478.lightSlot flats1478 terminal1478) 61 62 :=
  @segment _ 61 1 (by kernel_check_true)

private theorem slot1478_62 : Segment (row1478.lightSlot flats1478 terminal1478) 62 63 :=
  @segment _ 62 1 (by kernel_check_true)

private theorem slot1478_63 : Segment (row1478.lightSlot flats1478 terminal1478) 63 64 :=
  @segment _ 63 1 (by kernel_check_true)

theorem part1478_60 : Segment (row1478.lightSlot flats1478 terminal1478) 60 64 :=
  combine (combine slot1478_60 slot1478_61) (combine slot1478_62 slot1478_63)

end Levine.RankThreeLowCharts
