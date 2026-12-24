import Levine.RankThreeLowCharts.Replay0000Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot0_20 : Segment (row0.lightSlot flats0 terminal0) 20 21 :=
  @segment _ 20 1 (by kernel_check_true)

private theorem slot0_21 : Segment (row0.lightSlot flats0 terminal0) 21 22 :=
  @segment _ 21 1 (by kernel_check_true)

private theorem slot0_22 : Segment (row0.lightSlot flats0 terminal0) 22 23 :=
  @segment _ 22 1 (by kernel_check_true)

private theorem slot0_23 : Segment (row0.lightSlot flats0 terminal0) 23 24 :=
  @segment _ 23 1 (by kernel_check_true)

theorem part0_20 : Segment (row0.lightSlot flats0 terminal0) 20 24 :=
  combine (combine slot0_20 slot0_21) (combine slot0_22 slot0_23)

end Levine.RankThreeLowCharts
