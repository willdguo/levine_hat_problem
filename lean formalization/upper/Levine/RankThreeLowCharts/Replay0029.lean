import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data02

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal29 (_ : Nat) (_ : List Nat) := false

theorem tags29 : row29.agrees = true := by kernel_check_true

private theorem part29_0 : Segment (row29.fastSlot terminal29) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part29_4 : Segment (row29.fastSlot terminal29) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part29_8 : Segment (row29.fastSlot terminal29) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part29_12 : Segment (row29.fastSlot terminal29) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part29_16 : Segment (row29.fastSlot terminal29) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part29_20 : Segment (row29.fastSlot terminal29) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part29_24 : Segment (row29.fastSlot terminal29) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part29_28 : Segment (row29.fastSlot terminal29) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part29_32 : Segment (row29.fastSlot terminal29) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part29_36 : Segment (row29.fastSlot terminal29) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part29_40 : Segment (row29.fastSlot terminal29) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part29_44 : Segment (row29.fastSlot terminal29) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part29_48 : Segment (row29.fastSlot terminal29) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part29_52 : Segment (row29.fastSlot terminal29) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part29_56 : Segment (row29.fastSlot terminal29) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part29_60 : Segment (row29.fastSlot terminal29) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay29 : row29.run terminal29 = true :=
  row29.run_of_fast_segment (by decide) terminal29 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part29_0 part29_4) (combine part29_8 part29_12)) (combine (combine part29_16 part29_20) (combine part29_24 part29_28))) (combine (combine (combine part29_32 part29_36) (combine part29_40 part29_44)) (combine (combine part29_48 part29_52) (combine part29_56 part29_60))))

end Levine.RankThreeLowCharts
