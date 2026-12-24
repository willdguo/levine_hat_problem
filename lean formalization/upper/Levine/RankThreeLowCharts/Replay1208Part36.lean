import Levine.RankThreeLowCharts.Replay1208Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot1208_36 : Segment (row1208.lightSlot flats1208 terminal1208) 36 37 :=
  @segment _ 36 1 (by kernel_check_true)

private theorem slot1208_37 : Segment (row1208.lightSlot flats1208 terminal1208) 37 38 :=
  @segment _ 37 1 (by kernel_check_true)

private theorem slot1208_38 : Segment (row1208.lightSlot flats1208 terminal1208) 38 39 :=
  @segment _ 38 1 (by kernel_check_true)

private theorem slot1208_39 : Segment (row1208.lightSlot flats1208 terminal1208) 39 40 :=
  @segment _ 39 1 (by kernel_check_true)

theorem part1208_36 : Segment (row1208.lightSlot flats1208 terminal1208) 36 40 :=
  combine (combine slot1208_36 slot1208_37) (combine slot1208_38 slot1208_39)

end Levine.RankThreeLowCharts
