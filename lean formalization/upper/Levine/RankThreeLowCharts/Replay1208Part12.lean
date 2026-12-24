import Levine.RankThreeLowCharts.Replay1208Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot1208_12 : Segment (row1208.lightSlot flats1208 terminal1208) 12 13 :=
  @segment _ 12 1 (by kernel_check_true)

private theorem slot1208_13 : Segment (row1208.lightSlot flats1208 terminal1208) 13 14 :=
  @segment _ 13 1 (by kernel_check_true)

private theorem slot1208_14 : Segment (row1208.lightSlot flats1208 terminal1208) 14 15 :=
  @segment _ 14 1 (by kernel_check_true)

private theorem slot1208_15 : Segment (row1208.lightSlot flats1208 terminal1208) 15 16 :=
  @segment _ 15 1 (by kernel_check_true)

theorem part1208_12 : Segment (row1208.lightSlot flats1208 terminal1208) 12 16 :=
  combine (combine slot1208_12 slot1208_13) (combine slot1208_14 slot1208_15)

end Levine.RankThreeLowCharts
