import Levine.RankThreeLowCharts.Replay1337Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot1337_44 : Segment (row1337.lightSlot flats1337 terminal1337) 44 45 :=
  @segment _ 44 1 (by kernel_check_true)

private theorem slot1337_45 : Segment (row1337.lightSlot flats1337 terminal1337) 45 46 :=
  @segment _ 45 1 (by kernel_check_true)

private theorem slot1337_46 : Segment (row1337.lightSlot flats1337 terminal1337) 46 47 :=
  @segment _ 46 1 (by kernel_check_true)

private theorem slot1337_47 : Segment (row1337.lightSlot flats1337 terminal1337) 47 48 :=
  @segment _ 47 1 (by kernel_check_true)

theorem part1337_44 : Segment (row1337.lightSlot flats1337 terminal1337) 44 48 :=
  combine (combine slot1337_44 slot1337_45) (combine slot1337_46 slot1337_47)

end Levine.RankThreeLowCharts
