import Levine.RankThreeLowCharts.Replay0000Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot0_48 : Segment (row0.lightSlot flats0 terminal0) 48 49 :=
  @segment _ 48 1 (by kernel_check_true)

private theorem slot0_49 : Segment (row0.lightSlot flats0 terminal0) 49 50 :=
  @segment _ 49 1 (by kernel_check_true)

private theorem slot0_50 : Segment (row0.lightSlot flats0 terminal0) 50 51 :=
  @segment _ 50 1 (by kernel_check_true)

private theorem slot0_51 : Segment (row0.lightSlot flats0 terminal0) 51 52 :=
  @segment _ 51 1 (by kernel_check_true)

theorem part0_48 : Segment (row0.lightSlot flats0 terminal0) 48 52 :=
  combine (combine slot0_48 slot0_49) (combine slot0_50 slot0_51)

end Levine.RankThreeLowCharts
