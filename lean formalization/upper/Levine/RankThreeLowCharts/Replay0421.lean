import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data25

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal421 (_ : Nat) (_ : List Nat) := false

theorem tags421 : row421.agrees = true := by kernel_check_true

private theorem part421_0 : Segment (row421.fastSlot terminal421) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part421_4 : Segment (row421.fastSlot terminal421) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part421_8 : Segment (row421.fastSlot terminal421) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part421_12 : Segment (row421.fastSlot terminal421) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part421_16 : Segment (row421.fastSlot terminal421) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part421_20 : Segment (row421.fastSlot terminal421) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part421_24 : Segment (row421.fastSlot terminal421) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part421_28 : Segment (row421.fastSlot terminal421) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part421_32 : Segment (row421.fastSlot terminal421) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part421_36 : Segment (row421.fastSlot terminal421) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part421_40 : Segment (row421.fastSlot terminal421) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part421_44 : Segment (row421.fastSlot terminal421) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part421_48 : Segment (row421.fastSlot terminal421) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part421_52 : Segment (row421.fastSlot terminal421) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part421_56 : Segment (row421.fastSlot terminal421) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part421_60 : Segment (row421.fastSlot terminal421) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay421 : row421.run terminal421 = true :=
  row421.run_of_fast_segment (by decide) terminal421 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part421_0 part421_4) (combine part421_8 part421_12)) (combine (combine part421_16 part421_20) (combine part421_24 part421_28))) (combine (combine (combine part421_32 part421_36) (combine part421_40 part421_44)) (combine (combine part421_48 part421_52) (combine part421_56 part421_60))))

end Levine.RankThreeLowCharts
