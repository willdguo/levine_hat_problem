import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data13

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal238 (_ : Nat) (_ : List Nat) := false

theorem tags238 : row238.agrees = true := by kernel_check_true

private theorem part238_0 : Segment (row238.fastSlot terminal238) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part238_4 : Segment (row238.fastSlot terminal238) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part238_8 : Segment (row238.fastSlot terminal238) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part238_12 : Segment (row238.fastSlot terminal238) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part238_16 : Segment (row238.fastSlot terminal238) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part238_20 : Segment (row238.fastSlot terminal238) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part238_24 : Segment (row238.fastSlot terminal238) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part238_28 : Segment (row238.fastSlot terminal238) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part238_32 : Segment (row238.fastSlot terminal238) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part238_36 : Segment (row238.fastSlot terminal238) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part238_40 : Segment (row238.fastSlot terminal238) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part238_44 : Segment (row238.fastSlot terminal238) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part238_48 : Segment (row238.fastSlot terminal238) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part238_52 : Segment (row238.fastSlot terminal238) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part238_56 : Segment (row238.fastSlot terminal238) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part238_60 : Segment (row238.fastSlot terminal238) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay238 : row238.run terminal238 = true :=
  row238.run_of_fast_segment (by decide) terminal238 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part238_0 part238_4) (combine part238_8 part238_12)) (combine (combine part238_16 part238_20) (combine part238_24 part238_28))) (combine (combine (combine part238_32 part238_36) (combine part238_40 part238_44)) (combine (combine part238_48 part238_52) (combine part238_56 part238_60))))

end Levine.RankThreeLowCharts
