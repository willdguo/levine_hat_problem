import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data27

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal464 (_ : Nat) (_ : List Nat) := false

theorem tags464 : row464.agrees = true := by kernel_check_true

private theorem part464_0 : Segment (row464.fastSlot terminal464) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part464_4 : Segment (row464.fastSlot terminal464) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part464_8 : Segment (row464.fastSlot terminal464) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part464_12 : Segment (row464.fastSlot terminal464) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part464_16 : Segment (row464.fastSlot terminal464) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part464_20 : Segment (row464.fastSlot terminal464) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part464_24 : Segment (row464.fastSlot terminal464) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part464_28 : Segment (row464.fastSlot terminal464) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part464_32 : Segment (row464.fastSlot terminal464) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part464_36 : Segment (row464.fastSlot terminal464) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part464_40 : Segment (row464.fastSlot terminal464) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part464_44 : Segment (row464.fastSlot terminal464) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part464_48 : Segment (row464.fastSlot terminal464) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part464_52 : Segment (row464.fastSlot terminal464) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part464_56 : Segment (row464.fastSlot terminal464) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part464_60 : Segment (row464.fastSlot terminal464) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay464 : row464.run terminal464 = true :=
  row464.run_of_fast_segment (by decide) terminal464 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part464_0 part464_4) (combine part464_8 part464_12)) (combine (combine part464_16 part464_20) (combine part464_24 part464_28))) (combine (combine (combine part464_32 part464_36) (combine part464_40 part464_44)) (combine (combine part464_48 part464_52) (combine part464_56 part464_60))))

end Levine.RankThreeLowCharts
