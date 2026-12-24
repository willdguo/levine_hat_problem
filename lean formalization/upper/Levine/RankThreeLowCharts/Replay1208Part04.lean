import Levine.RankThreeLowCharts.Replay1208Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot1208_4 : Segment (row1208.lightSlot flats1208 terminal1208) 4 5 :=
  @segment _ 4 1 (by kernel_check_true)

private theorem slot1208_5 : Segment (row1208.lightSlot flats1208 terminal1208) 5 6 :=
  @segment _ 5 1 (by kernel_check_true)

private theorem slot1208_6 : Segment (row1208.lightSlot flats1208 terminal1208) 6 7 :=
  @segment _ 6 1 (by kernel_check_true)

private theorem slot1208_7 : Segment (row1208.lightSlot flats1208 terminal1208) 7 8 :=
  @segment _ 7 1 (by kernel_check_true)

theorem part1208_4 : Segment (row1208.lightSlot flats1208 terminal1208) 4 8 :=
  combine (combine slot1208_4 slot1208_5) (combine slot1208_6 slot1208_7)

end Levine.RankThreeLowCharts
