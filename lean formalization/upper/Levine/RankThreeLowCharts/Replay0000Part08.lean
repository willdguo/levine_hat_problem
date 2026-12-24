import Levine.RankThreeLowCharts.Replay0000Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot0_8 : Segment (row0.lightSlot flats0 terminal0) 8 9 :=
  @segment _ 8 1 (by kernel_check_true)

private theorem slot0_9 : Segment (row0.lightSlot flats0 terminal0) 9 10 :=
  @segment _ 9 1 (by kernel_check_true)

private theorem slot0_10 : Segment (row0.lightSlot flats0 terminal0) 10 11 :=
  @segment _ 10 1 (by kernel_check_true)

private theorem slot0_11 : Segment (row0.lightSlot flats0 terminal0) 11 12 :=
  @segment _ 11 1 (by kernel_check_true)

theorem part0_8 : Segment (row0.lightSlot flats0 terminal0) 8 12 :=
  combine (combine slot0_8 slot0_9) (combine slot0_10 slot0_11)

end Levine.RankThreeLowCharts
