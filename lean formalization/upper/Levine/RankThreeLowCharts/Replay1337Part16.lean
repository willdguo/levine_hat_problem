import Levine.RankThreeLowCharts.Replay1337Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot1337_16 : Segment (row1337.lightSlot flats1337 terminal1337) 16 17 :=
  @segment _ 16 1 (by kernel_check_true)

private theorem slot1337_17 : Segment (row1337.lightSlot flats1337 terminal1337) 17 18 :=
  @segment _ 17 1 (by kernel_check_true)

private theorem slot1337_18 : Segment (row1337.lightSlot flats1337 terminal1337) 18 19 :=
  @segment _ 18 1 (by kernel_check_true)

private theorem slot1337_19 : Segment (row1337.lightSlot flats1337 terminal1337) 19 20 :=
  @segment _ 19 1 (by kernel_check_true)

theorem part1337_16 : Segment (row1337.lightSlot flats1337 terminal1337) 16 20 :=
  combine (combine slot1337_16 slot1337_17) (combine slot1337_18 slot1337_19)

end Levine.RankThreeLowCharts
