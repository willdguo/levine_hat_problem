import Levine.RankThreeLowCharts.Replay1337Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot1337_4 : Segment (row1337.lightSlot flats1337 terminal1337) 4 5 :=
  @segment _ 4 1 (by kernel_check_true)

private theorem slot1337_5 : Segment (row1337.lightSlot flats1337 terminal1337) 5 6 :=
  @segment _ 5 1 (by kernel_check_true)

private theorem slot1337_6 : Segment (row1337.lightSlot flats1337 terminal1337) 6 7 :=
  @segment _ 6 1 (by kernel_check_true)

private theorem slot1337_7 : Segment (row1337.lightSlot flats1337 terminal1337) 7 8 :=
  @segment _ 7 1 (by kernel_check_true)

theorem part1337_4 : Segment (row1337.lightSlot flats1337 terminal1337) 4 8 :=
  combine (combine slot1337_4 slot1337_5) (combine slot1337_6 slot1337_7)

end Levine.RankThreeLowCharts
