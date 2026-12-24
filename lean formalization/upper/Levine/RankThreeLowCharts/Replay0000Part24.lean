import Levine.RankThreeLowCharts.Replay0000Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot0_24 : Segment (row0.lightSlot flats0 terminal0) 24 25 :=
  @segment _ 24 1 (by kernel_check_true)

private theorem slot0_25 : Segment (row0.lightSlot flats0 terminal0) 25 26 :=
  @segment _ 25 1 (by kernel_check_true)

private theorem slot0_26 : Segment (row0.lightSlot flats0 terminal0) 26 27 :=
  @segment _ 26 1 (by kernel_check_true)

private theorem slot0_27 : Segment (row0.lightSlot flats0 terminal0) 27 28 :=
  @segment _ 27 1 (by kernel_check_true)

theorem part0_24 : Segment (row0.lightSlot flats0 terminal0) 24 28 :=
  combine (combine slot0_24 slot0_25) (combine slot0_26 slot0_27)

end Levine.RankThreeLowCharts
