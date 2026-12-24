import Levine.RankThreeLowCharts.Replay1478Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot1478_52 : Segment (row1478.lightSlot flats1478 terminal1478) 52 53 :=
  @segment _ 52 1 (by kernel_check_true)

private theorem slot1478_53 : Segment (row1478.lightSlot flats1478 terminal1478) 53 54 :=
  @segment _ 53 1 (by kernel_check_true)

private theorem slot1478_54 : Segment (row1478.lightSlot flats1478 terminal1478) 54 55 :=
  @segment _ 54 1 (by kernel_check_true)

private theorem slot1478_55 : Segment (row1478.lightSlot flats1478 terminal1478) 55 56 :=
  @segment _ 55 1 (by kernel_check_true)

theorem part1478_52 : Segment (row1478.lightSlot flats1478 terminal1478) 52 56 :=
  combine (combine slot1478_52 slot1478_53) (combine slot1478_54 slot1478_55)

end Levine.RankThreeLowCharts
