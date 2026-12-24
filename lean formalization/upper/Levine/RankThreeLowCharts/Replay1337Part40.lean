import Levine.RankThreeLowCharts.Replay1337Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot1337_40 : Segment (row1337.lightSlot flats1337 terminal1337) 40 41 :=
  @segment _ 40 1 (by kernel_check_true)

private theorem slot1337_41 : Segment (row1337.lightSlot flats1337 terminal1337) 41 42 :=
  @segment _ 41 1 (by kernel_check_true)

private theorem slot1337_42 : Segment (row1337.lightSlot flats1337 terminal1337) 42 43 :=
  @segment _ 42 1 (by kernel_check_true)

private theorem slot1337_43 : Segment (row1337.lightSlot flats1337 terminal1337) 43 44 :=
  @segment _ 43 1 (by kernel_check_true)

theorem part1337_40 : Segment (row1337.lightSlot flats1337 terminal1337) 40 44 :=
  combine (combine slot1337_40 slot1337_41) (combine slot1337_42 slot1337_43)

end Levine.RankThreeLowCharts
