import Levine.RankThreeLowCharts.Replay0000Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot0_28 : Segment (row0.lightSlot flats0 terminal0) 28 29 :=
  @segment _ 28 1 (by kernel_check_true)

private theorem slot0_29 : Segment (row0.lightSlot flats0 terminal0) 29 30 :=
  @segment _ 29 1 (by kernel_check_true)

private theorem slot0_30 : Segment (row0.lightSlot flats0 terminal0) 30 31 :=
  @segment _ 30 1 (by kernel_check_true)

private theorem slot0_31 : Segment (row0.lightSlot flats0 terminal0) 31 32 :=
  @segment _ 31 1 (by kernel_check_true)

theorem part0_28 : Segment (row0.lightSlot flats0 terminal0) 28 32 :=
  combine (combine slot0_28 slot0_29) (combine slot0_30 slot0_31)

end Levine.RankThreeLowCharts
