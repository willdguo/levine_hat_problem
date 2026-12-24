import Levine.RankThreeLowCharts.Replay0000Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot0_56 : Segment (row0.lightSlot flats0 terminal0) 56 57 :=
  @segment _ 56 1 (by kernel_check_true)

private theorem slot0_57 : Segment (row0.lightSlot flats0 terminal0) 57 58 :=
  @segment _ 57 1 (by kernel_check_true)

private theorem slot0_58 : Segment (row0.lightSlot flats0 terminal0) 58 59 :=
  @segment _ 58 1 (by kernel_check_true)

private theorem slot0_59 : Segment (row0.lightSlot flats0 terminal0) 59 60 :=
  @segment _ 59 1 (by kernel_check_true)

theorem part0_56 : Segment (row0.lightSlot flats0 terminal0) 56 60 :=
  combine (combine slot0_56 slot0_57) (combine slot0_58 slot0_59)

end Levine.RankThreeLowCharts
