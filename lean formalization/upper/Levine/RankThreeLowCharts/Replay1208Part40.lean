import Levine.RankThreeLowCharts.Replay1208Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot1208_40 : Segment (row1208.lightSlot flats1208 terminal1208) 40 41 :=
  @segment _ 40 1 (by kernel_check_true)

private theorem slot1208_41 : Segment (row1208.lightSlot flats1208 terminal1208) 41 42 :=
  @segment _ 41 1 (by kernel_check_true)

private theorem slot1208_42 : Segment (row1208.lightSlot flats1208 terminal1208) 42 43 :=
  @segment _ 42 1 (by kernel_check_true)

private theorem slot1208_43 : Segment (row1208.lightSlot flats1208 terminal1208) 43 44 :=
  @segment _ 43 1 (by kernel_check_true)

theorem part1208_40 : Segment (row1208.lightSlot flats1208 terminal1208) 40 44 :=
  combine (combine slot1208_40 slot1208_41) (combine slot1208_42 slot1208_43)

end Levine.RankThreeLowCharts
