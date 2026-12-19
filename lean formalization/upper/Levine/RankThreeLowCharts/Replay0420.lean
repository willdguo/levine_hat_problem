import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data24

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal420 (_ : Nat) (_ : List Nat) := false

theorem tags420 : row420.agrees = true := by kernel_check_true

private theorem part420_0 : Segment (row420.fastSlot terminal420) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part420_4 : Segment (row420.fastSlot terminal420) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part420_8 : Segment (row420.fastSlot terminal420) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part420_12 : Segment (row420.fastSlot terminal420) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part420_16 : Segment (row420.fastSlot terminal420) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part420_20 : Segment (row420.fastSlot terminal420) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part420_24 : Segment (row420.fastSlot terminal420) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part420_28 : Segment (row420.fastSlot terminal420) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part420_32 : Segment (row420.fastSlot terminal420) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part420_36 : Segment (row420.fastSlot terminal420) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part420_40 : Segment (row420.fastSlot terminal420) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part420_44 : Segment (row420.fastSlot terminal420) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part420_48 : Segment (row420.fastSlot terminal420) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part420_52 : Segment (row420.fastSlot terminal420) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part420_56 : Segment (row420.fastSlot terminal420) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part420_60 : Segment (row420.fastSlot terminal420) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay420 : row420.run terminal420 = true :=
  row420.run_of_fast_segment (by decide) terminal420 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part420_0 part420_4) (combine part420_8 part420_12)) (combine (combine part420_16 part420_20) (combine part420_24 part420_28))) (combine (combine (combine part420_32 part420_36) (combine part420_40 part420_44)) (combine (combine part420_48 part420_52) (combine part420_56 part420_60))))

end Levine.RankThreeLowCharts
