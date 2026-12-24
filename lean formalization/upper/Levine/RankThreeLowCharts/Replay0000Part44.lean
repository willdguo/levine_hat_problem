import Levine.RankThreeLowCharts.Replay0000Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot0_44 : Segment (row0.lightSlot flats0 terminal0) 44 45 :=
  @segment _ 44 1 (by kernel_check_true)

private theorem slot0_45 : Segment (row0.lightSlot flats0 terminal0) 45 46 :=
  @segment _ 45 1 (by kernel_check_true)

private theorem slot0_46 : Segment (row0.lightSlot flats0 terminal0) 46 47 :=
  @segment _ 46 1 (by kernel_check_true)

private theorem slot0_47 : Segment (row0.lightSlot flats0 terminal0) 47 48 :=
  @segment _ 47 1 (by kernel_check_true)

theorem part0_44 : Segment (row0.lightSlot flats0 terminal0) 44 48 :=
  combine (combine slot0_44 slot0_45) (combine slot0_46 slot0_47)

end Levine.RankThreeLowCharts
