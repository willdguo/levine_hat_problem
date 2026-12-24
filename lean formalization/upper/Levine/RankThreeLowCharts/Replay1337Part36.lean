import Levine.RankThreeLowCharts.Replay1337Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot1337_36 : Segment (row1337.lightSlot flats1337 terminal1337) 36 37 :=
  @segment _ 36 1 (by kernel_check_true)

private theorem slot1337_37 : Segment (row1337.lightSlot flats1337 terminal1337) 37 38 :=
  @segment _ 37 1 (by kernel_check_true)

private theorem slot1337_38 : Segment (row1337.lightSlot flats1337 terminal1337) 38 39 :=
  @segment _ 38 1 (by kernel_check_true)

private theorem slot1337_39 : Segment (row1337.lightSlot flats1337 terminal1337) 39 40 :=
  @segment _ 39 1 (by kernel_check_true)

theorem part1337_36 : Segment (row1337.lightSlot flats1337 terminal1337) 36 40 :=
  combine (combine slot1337_36 slot1337_37) (combine slot1337_38 slot1337_39)

end Levine.RankThreeLowCharts
