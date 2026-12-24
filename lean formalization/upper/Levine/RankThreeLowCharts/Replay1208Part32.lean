import Levine.RankThreeLowCharts.Replay1208Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot1208_32 : Segment (row1208.lightSlot flats1208 terminal1208) 32 33 :=
  @segment _ 32 1 (by kernel_check_true)

private theorem slot1208_33 : Segment (row1208.lightSlot flats1208 terminal1208) 33 34 :=
  @segment _ 33 1 (by kernel_check_true)

private theorem slot1208_34 : Segment (row1208.lightSlot flats1208 terminal1208) 34 35 :=
  @segment _ 34 1 (by kernel_check_true)

private theorem slot1208_35 : Segment (row1208.lightSlot flats1208 terminal1208) 35 36 :=
  @segment _ 35 1 (by kernel_check_true)

theorem part1208_32 : Segment (row1208.lightSlot flats1208 terminal1208) 32 36 :=
  combine (combine slot1208_32 slot1208_33) (combine slot1208_34 slot1208_35)

end Levine.RankThreeLowCharts
