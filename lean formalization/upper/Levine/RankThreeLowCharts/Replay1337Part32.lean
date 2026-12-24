import Levine.RankThreeLowCharts.Replay1337Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot1337_32 : Segment (row1337.lightSlot flats1337 terminal1337) 32 33 :=
  @segment _ 32 1 (by kernel_check_true)

private theorem slot1337_33 : Segment (row1337.lightSlot flats1337 terminal1337) 33 34 :=
  @segment _ 33 1 (by kernel_check_true)

private theorem slot1337_34 : Segment (row1337.lightSlot flats1337 terminal1337) 34 35 :=
  @segment _ 34 1 (by kernel_check_true)

private theorem slot1337_35 : Segment (row1337.lightSlot flats1337 terminal1337) 35 36 :=
  @segment _ 35 1 (by kernel_check_true)

theorem part1337_32 : Segment (row1337.lightSlot flats1337 terminal1337) 32 36 :=
  combine (combine slot1337_32 slot1337_33) (combine slot1337_34 slot1337_35)

end Levine.RankThreeLowCharts
