import Levine.RankThreeLowCharts.Replay1208Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot1208_16 : Segment (row1208.lightSlot flats1208 terminal1208) 16 17 :=
  @segment _ 16 1 (by kernel_check_true)

private theorem slot1208_17 : Segment (row1208.lightSlot flats1208 terminal1208) 17 18 :=
  @segment _ 17 1 (by kernel_check_true)

private theorem slot1208_18 : Segment (row1208.lightSlot flats1208 terminal1208) 18 19 :=
  @segment _ 18 1 (by kernel_check_true)

private theorem slot1208_19 : Segment (row1208.lightSlot flats1208 terminal1208) 19 20 :=
  @segment _ 19 1 (by kernel_check_true)

theorem part1208_16 : Segment (row1208.lightSlot flats1208 terminal1208) 16 20 :=
  combine (combine slot1208_16 slot1208_17) (combine slot1208_18 slot1208_19)

end Levine.RankThreeLowCharts
