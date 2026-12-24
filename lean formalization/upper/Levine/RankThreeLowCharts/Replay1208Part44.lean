import Levine.RankThreeLowCharts.Replay1208Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot1208_44 : Segment (row1208.lightSlot flats1208 terminal1208) 44 45 :=
  @segment _ 44 1 (by kernel_check_true)

private theorem slot1208_45 : Segment (row1208.lightSlot flats1208 terminal1208) 45 46 :=
  @segment _ 45 1 (by kernel_check_true)

private theorem slot1208_46 : Segment (row1208.lightSlot flats1208 terminal1208) 46 47 :=
  @segment _ 46 1 (by kernel_check_true)

private theorem slot1208_47 : Segment (row1208.lightSlot flats1208 terminal1208) 47 48 :=
  @segment _ 47 1 (by kernel_check_true)

theorem part1208_44 : Segment (row1208.lightSlot flats1208 terminal1208) 44 48 :=
  combine (combine slot1208_44 slot1208_45) (combine slot1208_46 slot1208_47)

end Levine.RankThreeLowCharts
