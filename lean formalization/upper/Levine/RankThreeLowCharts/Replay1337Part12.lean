import Levine.RankThreeLowCharts.Replay1337Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot1337_12 : Segment (row1337.lightSlot flats1337 terminal1337) 12 13 :=
  @segment _ 12 1 (by kernel_check_true)

private theorem slot1337_13 : Segment (row1337.lightSlot flats1337 terminal1337) 13 14 :=
  @segment _ 13 1 (by kernel_check_true)

private theorem slot1337_14 : Segment (row1337.lightSlot flats1337 terminal1337) 14 15 :=
  @segment _ 14 1 (by kernel_check_true)

private theorem slot1337_15 : Segment (row1337.lightSlot flats1337 terminal1337) 15 16 :=
  @segment _ 15 1 (by kernel_check_true)

theorem part1337_12 : Segment (row1337.lightSlot flats1337 terminal1337) 12 16 :=
  combine (combine slot1337_12 slot1337_13) (combine slot1337_14 slot1337_15)

end Levine.RankThreeLowCharts
