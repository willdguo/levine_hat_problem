import Levine.RankThreeLowCharts.Replay0000Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot0_32 : Segment (row0.lightSlot flats0 terminal0) 32 33 :=
  @segment _ 32 1 (by kernel_check_true)

private theorem slot0_33 : Segment (row0.lightSlot flats0 terminal0) 33 34 :=
  @segment _ 33 1 (by kernel_check_true)

private theorem slot0_34 : Segment (row0.lightSlot flats0 terminal0) 34 35 :=
  @segment _ 34 1 (by kernel_check_true)

private theorem slot0_35 : Segment (row0.lightSlot flats0 terminal0) 35 36 :=
  @segment _ 35 1 (by kernel_check_true)

theorem part0_32 : Segment (row0.lightSlot flats0 terminal0) 32 36 :=
  combine (combine slot0_32 slot0_33) (combine slot0_34 slot0_35)

end Levine.RankThreeLowCharts
