import Levine.RankThreeLowCharts.Replay1208Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot1208_48 : Segment (row1208.lightSlot flats1208 terminal1208) 48 49 :=
  @segment _ 48 1 (by kernel_check_true)

private theorem slot1208_49 : Segment (row1208.lightSlot flats1208 terminal1208) 49 50 :=
  @segment _ 49 1 (by kernel_check_true)

private theorem slot1208_50 : Segment (row1208.lightSlot flats1208 terminal1208) 50 51 :=
  @segment _ 50 1 (by kernel_check_true)

private theorem slot1208_51 : Segment (row1208.lightSlot flats1208 terminal1208) 51 52 :=
  @segment _ 51 1 (by kernel_check_true)

theorem part1208_48 : Segment (row1208.lightSlot flats1208 terminal1208) 48 52 :=
  combine (combine slot1208_48 slot1208_49) (combine slot1208_50 slot1208_51)

end Levine.RankThreeLowCharts
