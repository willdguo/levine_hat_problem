import Levine.RankThreeLowCharts.Replay1208Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot1208_20 : Segment (row1208.lightSlot flats1208 terminal1208) 20 21 :=
  @segment _ 20 1 (by kernel_check_true)

private theorem slot1208_21 : Segment (row1208.lightSlot flats1208 terminal1208) 21 22 :=
  @segment _ 21 1 (by kernel_check_true)

private theorem slot1208_22 : Segment (row1208.lightSlot flats1208 terminal1208) 22 23 :=
  @segment _ 22 1 (by kernel_check_true)

private theorem slot1208_23 : Segment (row1208.lightSlot flats1208 terminal1208) 23 24 :=
  @segment _ 23 1 (by kernel_check_true)

theorem part1208_20 : Segment (row1208.lightSlot flats1208 terminal1208) 20 24 :=
  combine (combine slot1208_20 slot1208_21) (combine slot1208_22 slot1208_23)

end Levine.RankThreeLowCharts
