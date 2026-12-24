import Levine.RankThreeLowCharts.Replay0000Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot0_36 : Segment (row0.lightSlot flats0 terminal0) 36 37 :=
  @segment _ 36 1 (by kernel_check_true)

private theorem slot0_37 : Segment (row0.lightSlot flats0 terminal0) 37 38 :=
  @segment _ 37 1 (by kernel_check_true)

private theorem slot0_38 : Segment (row0.lightSlot flats0 terminal0) 38 39 :=
  @segment _ 38 1 (by kernel_check_true)

private theorem slot0_39 : Segment (row0.lightSlot flats0 terminal0) 39 40 :=
  @segment _ 39 1 (by kernel_check_true)

theorem part0_36 : Segment (row0.lightSlot flats0 terminal0) 36 40 :=
  combine (combine slot0_36 slot0_37) (combine slot0_38 slot0_39)

end Levine.RankThreeLowCharts
