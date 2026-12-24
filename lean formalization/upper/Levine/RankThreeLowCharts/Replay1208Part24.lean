import Levine.RankThreeLowCharts.Replay1208Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot1208_24 : Segment (row1208.lightSlot flats1208 terminal1208) 24 25 :=
  @segment _ 24 1 (by kernel_check_true)

private theorem slot1208_25 : Segment (row1208.lightSlot flats1208 terminal1208) 25 26 :=
  @segment _ 25 1 (by kernel_check_true)

private theorem slot1208_26 : Segment (row1208.lightSlot flats1208 terminal1208) 26 27 :=
  @segment _ 26 1 (by kernel_check_true)

private theorem slot1208_27 : Segment (row1208.lightSlot flats1208 terminal1208) 27 28 :=
  @segment _ 27 1 (by kernel_check_true)

theorem part1208_24 : Segment (row1208.lightSlot flats1208 terminal1208) 24 28 :=
  combine (combine slot1208_24 slot1208_25) (combine slot1208_26 slot1208_27)

end Levine.RankThreeLowCharts
