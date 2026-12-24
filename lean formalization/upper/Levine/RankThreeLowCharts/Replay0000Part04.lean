import Levine.RankThreeLowCharts.Replay0000Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot0_4 : Segment (row0.lightSlot flats0 terminal0) 4 5 :=
  @segment _ 4 1 (by kernel_check_true)

private theorem slot0_5 : Segment (row0.lightSlot flats0 terminal0) 5 6 :=
  @segment _ 5 1 (by kernel_check_true)

private theorem slot0_6 : Segment (row0.lightSlot flats0 terminal0) 6 7 :=
  @segment _ 6 1 (by kernel_check_true)

private theorem slot0_7 : Segment (row0.lightSlot flats0 terminal0) 7 8 :=
  @segment _ 7 1 (by kernel_check_true)

theorem part0_4 : Segment (row0.lightSlot flats0 terminal0) 4 8 :=
  combine (combine slot0_4 slot0_5) (combine slot0_6 slot0_7)

end Levine.RankThreeLowCharts
