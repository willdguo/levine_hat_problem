import Levine.RankThreeLowCharts.Replay1337Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot1337_60 : Segment (row1337.lightSlot flats1337 terminal1337) 60 61 :=
  @segment _ 60 1 (by kernel_check_true)

private theorem slot1337_61 : Segment (row1337.lightSlot flats1337 terminal1337) 61 62 :=
  @segment _ 61 1 (by kernel_check_true)

private theorem slot1337_62 : Segment (row1337.lightSlot flats1337 terminal1337) 62 63 :=
  @segment _ 62 1 (by kernel_check_true)

private theorem slot1337_63 : Segment (row1337.lightSlot flats1337 terminal1337) 63 64 :=
  @segment _ 63 1 (by kernel_check_true)

theorem part1337_60 : Segment (row1337.lightSlot flats1337 terminal1337) 60 64 :=
  combine (combine slot1337_60 slot1337_61) (combine slot1337_62 slot1337_63)

end Levine.RankThreeLowCharts
