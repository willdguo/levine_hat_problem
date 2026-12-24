import Levine.RankThreeLowCharts.Replay1208Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot1208_0 : Segment (row1208.lightSlot flats1208 terminal1208) 0 1 :=
  @segment _ 0 1 (by kernel_check_true)

private theorem slot1208_1 : Segment (row1208.lightSlot flats1208 terminal1208) 1 2 :=
  @segment _ 1 1 (by kernel_check_true)

private theorem slot1208_2 : Segment (row1208.lightSlot flats1208 terminal1208) 2 3 :=
  @segment _ 2 1 (by kernel_check_true)

private theorem slot1208_3 : Segment (row1208.lightSlot flats1208 terminal1208) 3 4 :=
  @segment _ 3 1 (by kernel_check_true)

theorem part1208_0 : Segment (row1208.lightSlot flats1208 terminal1208) 0 4 :=
  combine (combine slot1208_0 slot1208_1) (combine slot1208_2 slot1208_3)

end Levine.RankThreeLowCharts
