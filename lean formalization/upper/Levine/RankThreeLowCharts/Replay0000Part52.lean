import Levine.RankThreeLowCharts.Replay0000Data

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slot0_52 : Segment (row0.lightSlot flats0 terminal0) 52 53 :=
  @segment _ 52 1 (by kernel_check_true)

private theorem slot0_53 : Segment (row0.lightSlot flats0 terminal0) 53 54 :=
  @segment _ 53 1 (by kernel_check_true)

private theorem slot0_54 : Segment (row0.lightSlot flats0 terminal0) 54 55 :=
  @segment _ 54 1 (by kernel_check_true)

private theorem slot0_55 : Segment (row0.lightSlot flats0 terminal0) 55 56 :=
  @segment _ 55 1 (by kernel_check_true)

theorem part0_52 : Segment (row0.lightSlot flats0 terminal0) 52 56 :=
  combine (combine slot0_52 slot0_53) (combine slot0_54 slot0_55)

end Levine.RankThreeLowCharts
