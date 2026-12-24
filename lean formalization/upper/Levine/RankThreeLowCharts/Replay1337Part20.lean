import Levine.RankThreeLowCharts.Replay1337Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot1337_20 : Segment (row1337.lightSlot flats1337 terminal1337) 20 21 :=
  @segment _ 20 1 (by kernel_check_true)

private theorem slot1337_21 : Segment (row1337.lightSlot flats1337 terminal1337) 21 22 :=
  @segment _ 21 1 (by kernel_check_true)

private theorem slot1337_22 : Segment (row1337.lightSlot flats1337 terminal1337) 22 23 :=
  @segment _ 22 1 (by kernel_check_true)

private theorem slot1337_23 : Segment (row1337.lightSlot flats1337 terminal1337) 23 24 :=
  @segment _ 23 1 (by kernel_check_true)

theorem part1337_20 : Segment (row1337.lightSlot flats1337 terminal1337) 20 24 :=
  combine (combine slot1337_20 slot1337_21) (combine slot1337_22 slot1337_23)

end Levine.RankThreeLowCharts
