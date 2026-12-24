import Levine.RankThreeLowCharts.Replay1208Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot1208_60 : Segment (row1208.lightSlot flats1208 terminal1208) 60 61 :=
  @segment _ 60 1 (by kernel_check_true)

private theorem slot1208_61 : Segment (row1208.lightSlot flats1208 terminal1208) 61 62 :=
  @segment _ 61 1 (by kernel_check_true)

private theorem slot1208_62 : Segment (row1208.lightSlot flats1208 terminal1208) 62 63 :=
  @segment _ 62 1 (by kernel_check_true)

private theorem slot1208_63 : Segment (row1208.lightSlot flats1208 terminal1208) 63 64 :=
  @segment _ 63 1 (by kernel_check_true)

theorem part1208_60 : Segment (row1208.lightSlot flats1208 terminal1208) 60 64 :=
  combine (combine slot1208_60 slot1208_61) (combine slot1208_62 slot1208_63)

end Levine.RankThreeLowCharts
