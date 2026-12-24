import Levine.RankThreeLowCharts.Replay0000Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot0_16 : Segment (row0.lightSlot flats0 terminal0) 16 17 :=
  @segment _ 16 1 (by kernel_check_true)

private theorem slot0_17 : Segment (row0.lightSlot flats0 terminal0) 17 18 :=
  @segment _ 17 1 (by kernel_check_true)

private theorem slot0_18 : Segment (row0.lightSlot flats0 terminal0) 18 19 :=
  @segment _ 18 1 (by kernel_check_true)

private theorem slot0_19 : Segment (row0.lightSlot flats0 terminal0) 19 20 :=
  @segment _ 19 1 (by kernel_check_true)

theorem part0_16 : Segment (row0.lightSlot flats0 terminal0) 16 20 :=
  combine (combine slot0_16 slot0_17) (combine slot0_18 slot0_19)

end Levine.RankThreeLowCharts
