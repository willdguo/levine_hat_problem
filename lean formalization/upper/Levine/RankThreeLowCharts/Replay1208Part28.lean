import Levine.RankThreeLowCharts.Replay1208Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot1208_28 : Segment (row1208.lightSlot flats1208 terminal1208) 28 29 :=
  @segment _ 28 1 (by kernel_check_true)

private theorem slot1208_29 : Segment (row1208.lightSlot flats1208 terminal1208) 29 30 :=
  @segment _ 29 1 (by kernel_check_true)

private theorem slot1208_30 : Segment (row1208.lightSlot flats1208 terminal1208) 30 31 :=
  @segment _ 30 1 (by kernel_check_true)

private theorem slot1208_31 : Segment (row1208.lightSlot flats1208 terminal1208) 31 32 :=
  @segment _ 31 1 (by kernel_check_true)

theorem part1208_28 : Segment (row1208.lightSlot flats1208 terminal1208) 28 32 :=
  combine (combine slot1208_28 slot1208_29) (combine slot1208_30 slot1208_31)

end Levine.RankThreeLowCharts
