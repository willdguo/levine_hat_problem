import Levine.RankThreeLowCharts.Replay1337Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot1337_28 : Segment (row1337.lightSlot flats1337 terminal1337) 28 29 :=
  @segment _ 28 1 (by kernel_check_true)

private theorem slot1337_29 : Segment (row1337.lightSlot flats1337 terminal1337) 29 30 :=
  @segment _ 29 1 (by kernel_check_true)

private theorem slot1337_30 : Segment (row1337.lightSlot flats1337 terminal1337) 30 31 :=
  @segment _ 30 1 (by kernel_check_true)

private theorem slot1337_31 : Segment (row1337.lightSlot flats1337 terminal1337) 31 32 :=
  @segment _ 31 1 (by kernel_check_true)

theorem part1337_28 : Segment (row1337.lightSlot flats1337 terminal1337) 28 32 :=
  combine (combine slot1337_28 slot1337_29) (combine slot1337_30 slot1337_31)

end Levine.RankThreeLowCharts
