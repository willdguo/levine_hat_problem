import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data32

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal536 (_ : Nat) (_ : List Nat) := false

theorem tags536 : row536.agrees = true := by kernel_check_true

private theorem part536_0 : Segment (row536.fastSlot terminal536) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part536_4 : Segment (row536.fastSlot terminal536) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part536_8 : Segment (row536.fastSlot terminal536) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part536_12 : Segment (row536.fastSlot terminal536) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part536_16 : Segment (row536.fastSlot terminal536) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part536_20 : Segment (row536.fastSlot terminal536) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part536_24 : Segment (row536.fastSlot terminal536) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part536_28 : Segment (row536.fastSlot terminal536) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part536_32 : Segment (row536.fastSlot terminal536) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part536_36 : Segment (row536.fastSlot terminal536) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part536_40 : Segment (row536.fastSlot terminal536) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part536_44 : Segment (row536.fastSlot terminal536) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part536_48 : Segment (row536.fastSlot terminal536) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part536_52 : Segment (row536.fastSlot terminal536) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part536_56 : Segment (row536.fastSlot terminal536) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part536_60 : Segment (row536.fastSlot terminal536) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay536 : row536.run terminal536 = true :=
  row536.run_of_fast_segment (by decide) terminal536 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part536_0 part536_4) (combine part536_8 part536_12)) (combine (combine part536_16 part536_20) (combine part536_24 part536_28))) (combine (combine (combine part536_32 part536_36) (combine part536_40 part536_44)) (combine (combine part536_48 part536_52) (combine part536_56 part536_60))))

end Levine.RankThreeLowCharts
