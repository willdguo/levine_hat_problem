import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data40

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal804 (_ : Nat) (_ : List Nat) := false

theorem tags804 : row804.agrees = true := by kernel_check_true

private theorem part804_0 : Segment (row804.fastSlot terminal804) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part804_4 : Segment (row804.fastSlot terminal804) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part804_8 : Segment (row804.fastSlot terminal804) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part804_12 : Segment (row804.fastSlot terminal804) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part804_16 : Segment (row804.fastSlot terminal804) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part804_20 : Segment (row804.fastSlot terminal804) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part804_24 : Segment (row804.fastSlot terminal804) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part804_28 : Segment (row804.fastSlot terminal804) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part804_32 : Segment (row804.fastSlot terminal804) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part804_36 : Segment (row804.fastSlot terminal804) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part804_40 : Segment (row804.fastSlot terminal804) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part804_44 : Segment (row804.fastSlot terminal804) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part804_48 : Segment (row804.fastSlot terminal804) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part804_52 : Segment (row804.fastSlot terminal804) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part804_56 : Segment (row804.fastSlot terminal804) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part804_60 : Segment (row804.fastSlot terminal804) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay804 : row804.run terminal804 = true :=
  row804.run_of_fast_segment (by decide) terminal804 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part804_0 part804_4) (combine part804_8 part804_12)) (combine (combine part804_16 part804_20) (combine part804_24 part804_28))) (combine (combine (combine part804_32 part804_36) (combine part804_40 part804_44)) (combine (combine part804_48 part804_52) (combine part804_56 part804_60))))

end Levine.RankThreeLowCharts
