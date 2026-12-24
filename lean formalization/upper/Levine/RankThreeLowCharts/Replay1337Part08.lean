import Levine.RankThreeLowCharts.Replay1337Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot1337_8 : Segment (row1337.lightSlot flats1337 terminal1337) 8 9 :=
  @segment _ 8 1 (by kernel_check_true)

private theorem slot1337_9 : Segment (row1337.lightSlot flats1337 terminal1337) 9 10 :=
  @segment _ 9 1 (by kernel_check_true)

private theorem slot1337_10 : Segment (row1337.lightSlot flats1337 terminal1337) 10 11 :=
  @segment _ 10 1 (by kernel_check_true)

private theorem slot1337_11 : Segment (row1337.lightSlot flats1337 terminal1337) 11 12 :=
  @segment _ 11 1 (by kernel_check_true)

theorem part1337_8 : Segment (row1337.lightSlot flats1337 terminal1337) 8 12 :=
  combine (combine slot1337_8 slot1337_9) (combine slot1337_10 slot1337_11)

end Levine.RankThreeLowCharts
