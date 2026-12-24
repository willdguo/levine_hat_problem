import Levine.RankThreeLowCharts.Replay0000Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot0_40 : Segment (row0.lightSlot flats0 terminal0) 40 41 :=
  @segment _ 40 1 (by kernel_check_true)

private theorem slot0_41 : Segment (row0.lightSlot flats0 terminal0) 41 42 :=
  @segment _ 41 1 (by kernel_check_true)

private theorem slot0_42 : Segment (row0.lightSlot flats0 terminal0) 42 43 :=
  @segment _ 42 1 (by kernel_check_true)

private theorem slot0_43 : Segment (row0.lightSlot flats0 terminal0) 43 44 :=
  @segment _ 43 1 (by kernel_check_true)

theorem part0_40 : Segment (row0.lightSlot flats0 terminal0) 40 44 :=
  combine (combine slot0_40 slot0_41) (combine slot0_42 slot0_43)

end Levine.RankThreeLowCharts
