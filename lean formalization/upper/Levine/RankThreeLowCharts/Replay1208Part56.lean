import Levine.RankThreeLowCharts.Replay1208Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot1208_56 : Segment (row1208.lightSlot flats1208 terminal1208) 56 57 :=
  @segment _ 56 1 (by kernel_check_true)

private theorem slot1208_57 : Segment (row1208.lightSlot flats1208 terminal1208) 57 58 :=
  @segment _ 57 1 (by kernel_check_true)

private theorem slot1208_58 : Segment (row1208.lightSlot flats1208 terminal1208) 58 59 :=
  @segment _ 58 1 (by kernel_check_true)

private theorem slot1208_59 : Segment (row1208.lightSlot flats1208 terminal1208) 59 60 :=
  @segment _ 59 1 (by kernel_check_true)

theorem part1208_56 : Segment (row1208.lightSlot flats1208 terminal1208) 56 60 :=
  combine (combine slot1208_56 slot1208_57) (combine slot1208_58 slot1208_59)

end Levine.RankThreeLowCharts
