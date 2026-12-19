import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data14

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal257 (_ : Nat) (_ : List Nat) := false

theorem tags257 : row257.agrees = true := by kernel_check_true

private theorem part257_0 : Segment (row257.fastSlot terminal257) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part257_4 : Segment (row257.fastSlot terminal257) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part257_8 : Segment (row257.fastSlot terminal257) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part257_12 : Segment (row257.fastSlot terminal257) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part257_16 : Segment (row257.fastSlot terminal257) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part257_20 : Segment (row257.fastSlot terminal257) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part257_24 : Segment (row257.fastSlot terminal257) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part257_28 : Segment (row257.fastSlot terminal257) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part257_32 : Segment (row257.fastSlot terminal257) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part257_36 : Segment (row257.fastSlot terminal257) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part257_40 : Segment (row257.fastSlot terminal257) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part257_44 : Segment (row257.fastSlot terminal257) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part257_48 : Segment (row257.fastSlot terminal257) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part257_52 : Segment (row257.fastSlot terminal257) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part257_56 : Segment (row257.fastSlot terminal257) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part257_60 : Segment (row257.fastSlot terminal257) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay257 : row257.run terminal257 = true :=
  row257.run_of_fast_segment (by decide) terminal257 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part257_0 part257_4) (combine part257_8 part257_12)) (combine (combine part257_16 part257_20) (combine part257_24 part257_28))) (combine (combine (combine part257_32 part257_36) (combine part257_40 part257_44)) (combine (combine part257_48 part257_52) (combine part257_56 part257_60))))

end Levine.RankThreeLowCharts
