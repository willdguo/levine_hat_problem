import Levine.RankThreeLowCharts.Replay1337Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot1337_56 : Segment (row1337.lightSlot flats1337 terminal1337) 56 57 :=
  @segment _ 56 1 (by kernel_check_true)

private theorem slot1337_57 : Segment (row1337.lightSlot flats1337 terminal1337) 57 58 :=
  @segment _ 57 1 (by kernel_check_true)

private theorem slot1337_58 : Segment (row1337.lightSlot flats1337 terminal1337) 58 59 :=
  @segment _ 58 1 (by kernel_check_true)

private theorem slot1337_59 : Segment (row1337.lightSlot flats1337 terminal1337) 59 60 :=
  @segment _ 59 1 (by kernel_check_true)

theorem part1337_56 : Segment (row1337.lightSlot flats1337 terminal1337) 56 60 :=
  combine (combine slot1337_56 slot1337_57) (combine slot1337_58 slot1337_59)

end Levine.RankThreeLowCharts
