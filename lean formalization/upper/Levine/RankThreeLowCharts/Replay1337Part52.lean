import Levine.RankThreeLowCharts.Replay1337Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot1337_52 : Segment (row1337.lightSlot flats1337 terminal1337) 52 53 :=
  @segment _ 52 1 (by kernel_check_true)

private theorem slot1337_53 : Segment (row1337.lightSlot flats1337 terminal1337) 53 54 :=
  @segment _ 53 1 (by kernel_check_true)

private theorem slot1337_54 : Segment (row1337.lightSlot flats1337 terminal1337) 54 55 :=
  @segment _ 54 1 (by kernel_check_true)

private theorem slot1337_55 : Segment (row1337.lightSlot flats1337 terminal1337) 55 56 :=
  @segment _ 55 1 (by kernel_check_true)

theorem part1337_52 : Segment (row1337.lightSlot flats1337 terminal1337) 52 56 :=
  combine (combine slot1337_52 slot1337_53) (combine slot1337_54 slot1337_55)

end Levine.RankThreeLowCharts
