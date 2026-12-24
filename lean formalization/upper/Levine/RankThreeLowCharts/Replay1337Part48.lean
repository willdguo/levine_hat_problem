import Levine.RankThreeLowCharts.Replay1337Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot1337_48 : Segment (row1337.lightSlot flats1337 terminal1337) 48 49 :=
  @segment _ 48 1 (by kernel_check_true)

private theorem slot1337_49 : Segment (row1337.lightSlot flats1337 terminal1337) 49 50 :=
  @segment _ 49 1 (by kernel_check_true)

private theorem slot1337_50 : Segment (row1337.lightSlot flats1337 terminal1337) 50 51 :=
  @segment _ 50 1 (by kernel_check_true)

private theorem slot1337_51 : Segment (row1337.lightSlot flats1337 terminal1337) 51 52 :=
  @segment _ 51 1 (by kernel_check_true)

theorem part1337_48 : Segment (row1337.lightSlot flats1337 terminal1337) 48 52 :=
  combine (combine slot1337_48 slot1337_49) (combine slot1337_50 slot1337_51)

end Levine.RankThreeLowCharts
