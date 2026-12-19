import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data23

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal381 (_ : Nat) (_ : List Nat) := false

theorem tags381 : row381.agrees = true := by kernel_check_true

private theorem part381_0 : Segment (row381.fastSlot terminal381) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part381_4 : Segment (row381.fastSlot terminal381) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part381_8 : Segment (row381.fastSlot terminal381) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part381_12 : Segment (row381.fastSlot terminal381) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part381_16 : Segment (row381.fastSlot terminal381) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part381_20 : Segment (row381.fastSlot terminal381) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part381_24 : Segment (row381.fastSlot terminal381) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part381_28 : Segment (row381.fastSlot terminal381) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part381_32 : Segment (row381.fastSlot terminal381) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part381_36 : Segment (row381.fastSlot terminal381) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part381_40 : Segment (row381.fastSlot terminal381) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part381_44 : Segment (row381.fastSlot terminal381) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part381_48 : Segment (row381.fastSlot terminal381) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part381_52 : Segment (row381.fastSlot terminal381) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part381_56 : Segment (row381.fastSlot terminal381) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part381_60 : Segment (row381.fastSlot terminal381) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay381 : row381.run terminal381 = true :=
  row381.run_of_fast_segment (by decide) terminal381 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part381_0 part381_4) (combine part381_8 part381_12)) (combine (combine part381_16 part381_20) (combine part381_24 part381_28))) (combine (combine (combine part381_32 part381_36) (combine part381_40 part381_44)) (combine (combine part381_48 part381_52) (combine part381_56 part381_60))))

end Levine.RankThreeLowCharts
