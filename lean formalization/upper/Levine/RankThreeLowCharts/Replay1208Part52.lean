import Levine.RankThreeLowCharts.Replay1208Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot1208_52 : Segment (row1208.lightSlot flats1208 terminal1208) 52 53 :=
  @segment _ 52 1 (by kernel_check_true)

private theorem slot1208_53 : Segment (row1208.lightSlot flats1208 terminal1208) 53 54 :=
  @segment _ 53 1 (by kernel_check_true)

private theorem slot1208_54 : Segment (row1208.lightSlot flats1208 terminal1208) 54 55 :=
  @segment _ 54 1 (by kernel_check_true)

private theorem slot1208_55 : Segment (row1208.lightSlot flats1208 terminal1208) 55 56 :=
  @segment _ 55 1 (by kernel_check_true)

theorem part1208_52 : Segment (row1208.lightSlot flats1208 terminal1208) 52 56 :=
  combine (combine slot1208_52 slot1208_53) (combine slot1208_54 slot1208_55)

end Levine.RankThreeLowCharts
