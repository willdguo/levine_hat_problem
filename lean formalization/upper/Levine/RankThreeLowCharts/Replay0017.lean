import Levine.RankThreeLowCharts.First17

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem part17_4 : Segment (row17.fastSlot terminal17) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part17_8 : Segment (row17.fastSlot terminal17) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part17_12 : Segment (row17.fastSlot terminal17) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part17_16 : Segment (row17.fastSlot terminal17) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part17_20 : Segment (row17.fastSlot terminal17) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part17_24 : Segment (row17.fastSlot terminal17) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part17_28 : Segment (row17.fastSlot terminal17) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part17_32 : Segment (row17.fastSlot terminal17) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part17_36 : Segment (row17.fastSlot terminal17) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part17_40 : Segment (row17.fastSlot terminal17) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part17_44 : Segment (row17.fastSlot terminal17) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part17_48 : Segment (row17.fastSlot terminal17) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part17_52 : Segment (row17.fastSlot terminal17) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part17_56 : Segment (row17.fastSlot terminal17) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part17_60 : Segment (row17.fastSlot terminal17) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay17 : row17.run terminal17 = true :=
  row17.run_of_fast_segment (by decide) terminal17 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part17_0 part17_4) (combine part17_8 part17_12)) (combine (combine part17_16 part17_20) (combine part17_24 part17_28))) (combine (combine (combine part17_32 part17_36) (combine part17_40 part17_44)) (combine (combine part17_48 part17_52) (combine part17_56 part17_60))))

end Levine.RankThreeLowCharts
