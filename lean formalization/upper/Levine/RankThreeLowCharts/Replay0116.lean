import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data08

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal116 (_ : Nat) (_ : List Nat) := false

theorem tags116 : row116.agrees = true := by kernel_check_true

private theorem part116_0 : Segment (row116.fastSlot terminal116) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part116_4 : Segment (row116.fastSlot terminal116) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part116_8 : Segment (row116.fastSlot terminal116) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part116_12 : Segment (row116.fastSlot terminal116) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part116_16 : Segment (row116.fastSlot terminal116) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part116_20 : Segment (row116.fastSlot terminal116) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part116_24 : Segment (row116.fastSlot terminal116) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part116_28 : Segment (row116.fastSlot terminal116) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part116_32 : Segment (row116.fastSlot terminal116) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part116_36 : Segment (row116.fastSlot terminal116) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part116_40 : Segment (row116.fastSlot terminal116) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part116_44 : Segment (row116.fastSlot terminal116) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part116_48 : Segment (row116.fastSlot terminal116) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part116_52 : Segment (row116.fastSlot terminal116) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part116_56 : Segment (row116.fastSlot terminal116) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part116_60 : Segment (row116.fastSlot terminal116) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay116 : row116.run terminal116 = true :=
  row116.run_of_fast_segment (by decide) terminal116 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part116_0 part116_4) (combine part116_8 part116_12)) (combine (combine part116_16 part116_20) (combine part116_24 part116_28))) (combine (combine (combine part116_32 part116_36) (combine part116_40 part116_44)) (combine (combine part116_48 part116_52) (combine part116_56 part116_60))))

end Levine.RankThreeLowCharts
