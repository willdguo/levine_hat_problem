import Levine.RankThreeLowCharts.Replay0000Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot0_12 : Segment (row0.lightSlot flats0 terminal0) 12 13 :=
  @segment _ 12 1 (by kernel_check_true)

private theorem slot0_13 : Segment (row0.lightSlot flats0 terminal0) 13 14 :=
  @segment _ 13 1 (by kernel_check_true)

private theorem slot0_14 : Segment (row0.lightSlot flats0 terminal0) 14 15 :=
  @segment _ 14 1 (by kernel_check_true)

private theorem slot0_15 : Segment (row0.lightSlot flats0 terminal0) 15 16 :=
  @segment _ 15 1 (by kernel_check_true)

theorem part0_12 : Segment (row0.lightSlot flats0 terminal0) 12 16 :=
  combine (combine slot0_12 slot0_13) (combine slot0_14 slot0_15)

end Levine.RankThreeLowCharts
