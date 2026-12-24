import Levine.RankThreeLowCharts.Replay0000Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot0_0 : Segment (row0.lightSlot flats0 terminal0) 0 1 :=
  @segment _ 0 1 (by kernel_check_true)

private theorem slot0_1 : Segment (row0.lightSlot flats0 terminal0) 1 2 :=
  @segment _ 1 1 (by kernel_check_true)

private theorem slot0_2 : Segment (row0.lightSlot flats0 terminal0) 2 3 :=
  @segment _ 2 1 (by kernel_check_true)

private theorem slot0_3 : Segment (row0.lightSlot flats0 terminal0) 3 4 :=
  @segment _ 3 1 (by kernel_check_true)

theorem part0_0 : Segment (row0.lightSlot flats0 terminal0) 0 4 :=
  combine (combine slot0_0 slot0_1) (combine slot0_2 slot0_3)

end Levine.RankThreeLowCharts
