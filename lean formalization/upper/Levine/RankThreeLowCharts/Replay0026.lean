import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data01

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal26 (_ : Nat) (_ : List Nat) := false

theorem tags26 : row26.agrees = true := by kernel_check_true

private theorem part26_0 : Segment (row26.fastSlot terminal26) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part26_4 : Segment (row26.fastSlot terminal26) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part26_8 : Segment (row26.fastSlot terminal26) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part26_12 : Segment (row26.fastSlot terminal26) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part26_16 : Segment (row26.fastSlot terminal26) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part26_20 : Segment (row26.fastSlot terminal26) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part26_24 : Segment (row26.fastSlot terminal26) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part26_28 : Segment (row26.fastSlot terminal26) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part26_32 : Segment (row26.fastSlot terminal26) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part26_36 : Segment (row26.fastSlot terminal26) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part26_40 : Segment (row26.fastSlot terminal26) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part26_44 : Segment (row26.fastSlot terminal26) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part26_48 : Segment (row26.fastSlot terminal26) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part26_52 : Segment (row26.fastSlot terminal26) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part26_56 : Segment (row26.fastSlot terminal26) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part26_60 : Segment (row26.fastSlot terminal26) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay26 : row26.run terminal26 = true :=
  row26.run_of_fast_segment (by decide) terminal26 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part26_0 part26_4) (combine part26_8 part26_12)) (combine (combine part26_16 part26_20) (combine part26_24 part26_28))) (combine (combine (combine part26_32 part26_36) (combine part26_40 part26_44)) (combine (combine part26_48 part26_52) (combine part26_56 part26_60))))

end Levine.RankThreeLowCharts
