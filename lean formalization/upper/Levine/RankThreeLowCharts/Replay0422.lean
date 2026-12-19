import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data25

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal422 (_ : Nat) (_ : List Nat) := false

theorem tags422 : row422.agrees = true := by kernel_check_true

private theorem part422_0 : Segment (row422.fastSlot terminal422) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part422_4 : Segment (row422.fastSlot terminal422) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part422_8 : Segment (row422.fastSlot terminal422) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part422_12 : Segment (row422.fastSlot terminal422) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part422_16 : Segment (row422.fastSlot terminal422) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part422_20 : Segment (row422.fastSlot terminal422) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part422_24 : Segment (row422.fastSlot terminal422) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part422_28 : Segment (row422.fastSlot terminal422) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part422_32 : Segment (row422.fastSlot terminal422) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part422_36 : Segment (row422.fastSlot terminal422) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part422_40 : Segment (row422.fastSlot terminal422) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part422_44 : Segment (row422.fastSlot terminal422) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part422_48 : Segment (row422.fastSlot terminal422) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part422_52 : Segment (row422.fastSlot terminal422) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part422_56 : Segment (row422.fastSlot terminal422) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part422_60 : Segment (row422.fastSlot terminal422) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay422 : row422.run terminal422 = true :=
  row422.run_of_fast_segment (by decide) terminal422 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part422_0 part422_4) (combine part422_8 part422_12)) (combine (combine part422_16 part422_20) (combine part422_24 part422_28))) (combine (combine (combine part422_32 part422_36) (combine part422_40 part422_44)) (combine (combine part422_48 part422_52) (combine part422_56 part422_60))))

end Levine.RankThreeLowCharts
