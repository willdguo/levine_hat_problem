import Levine.RankThreeLowCharts.Replay1337Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot1337_0 : Segment (row1337.lightSlot flats1337 terminal1337) 0 1 :=
  @segment _ 0 1 (by kernel_check_true)

private theorem slot1337_1 : Segment (row1337.lightSlot flats1337 terminal1337) 1 2 :=
  @segment _ 1 1 (by kernel_check_true)

private theorem slot1337_2 : Segment (row1337.lightSlot flats1337 terminal1337) 2 3 :=
  @segment _ 2 1 (by kernel_check_true)

private theorem slot1337_3 : Segment (row1337.lightSlot flats1337 terminal1337) 3 4 :=
  @segment _ 3 1 (by kernel_check_true)

theorem part1337_0 : Segment (row1337.lightSlot flats1337 terminal1337) 0 4 :=
  combine (combine slot1337_0 slot1337_1) (combine slot1337_2 slot1337_3)

end Levine.RankThreeLowCharts
