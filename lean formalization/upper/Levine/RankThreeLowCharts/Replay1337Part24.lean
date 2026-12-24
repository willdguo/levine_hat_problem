import Levine.RankThreeLowCharts.Replay1337Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot1337_24 : Segment (row1337.lightSlot flats1337 terminal1337) 24 25 :=
  @segment _ 24 1 (by kernel_check_true)

private theorem slot1337_25 : Segment (row1337.lightSlot flats1337 terminal1337) 25 26 :=
  @segment _ 25 1 (by kernel_check_true)

private theorem slot1337_26 : Segment (row1337.lightSlot flats1337 terminal1337) 26 27 :=
  @segment _ 26 1 (by kernel_check_true)

private theorem slot1337_27 : Segment (row1337.lightSlot flats1337 terminal1337) 27 28 :=
  @segment _ 27 1 (by kernel_check_true)

theorem part1337_24 : Segment (row1337.lightSlot flats1337 terminal1337) 24 28 :=
  combine (combine slot1337_24 slot1337_25) (combine slot1337_26 slot1337_27)

end Levine.RankThreeLowCharts
