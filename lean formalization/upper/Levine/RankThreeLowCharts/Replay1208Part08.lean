import Levine.RankThreeLowCharts.Replay1208Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot1208_8 : Segment (row1208.lightSlot flats1208 terminal1208) 8 9 :=
  @segment _ 8 1 (by kernel_check_true)

private theorem slot1208_9 : Segment (row1208.lightSlot flats1208 terminal1208) 9 10 :=
  @segment _ 9 1 (by kernel_check_true)

private theorem slot1208_10 : Segment (row1208.lightSlot flats1208 terminal1208) 10 11 :=
  @segment _ 10 1 (by kernel_check_true)

private theorem slot1208_11 : Segment (row1208.lightSlot flats1208 terminal1208) 11 12 :=
  @segment _ 11 1 (by kernel_check_true)

theorem part1208_8 : Segment (row1208.lightSlot flats1208 terminal1208) 8 12 :=
  combine (combine slot1208_8 slot1208_9) (combine slot1208_10 slot1208_11)

end Levine.RankThreeLowCharts
