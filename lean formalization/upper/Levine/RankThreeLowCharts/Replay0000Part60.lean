import Levine.RankThreeLowCharts.Replay0000Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot0_60 : Segment (row0.lightSlot flats0 terminal0) 60 61 :=
  @segment _ 60 1 (by kernel_check_true)

private theorem slot0_61 : Segment (row0.lightSlot flats0 terminal0) 61 62 :=
  @segment _ 61 1 (by kernel_check_true)

private theorem slot0_62 : Segment (row0.lightSlot flats0 terminal0) 62 63 :=
  @segment _ 62 1 (by kernel_check_true)

private theorem slot0_63 : Segment (row0.lightSlot flats0 terminal0) 63 64 :=
  @segment _ 63 1 (by kernel_check_true)

theorem part0_60 : Segment (row0.lightSlot flats0 terminal0) 60 64 :=
  combine (combine slot0_60 slot0_61) (combine slot0_62 slot0_63)

end Levine.RankThreeLowCharts
