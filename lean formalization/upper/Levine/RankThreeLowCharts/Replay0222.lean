import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data12

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal222 (_ : Nat) (_ : List Nat) := false

theorem tags222 : row222.agrees = true := by kernel_check_true

private theorem part222_0 : Segment (row222.fastSlot terminal222) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part222_4 : Segment (row222.fastSlot terminal222) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part222_8 : Segment (row222.fastSlot terminal222) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part222_12 : Segment (row222.fastSlot terminal222) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part222_16 : Segment (row222.fastSlot terminal222) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part222_20 : Segment (row222.fastSlot terminal222) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part222_24 : Segment (row222.fastSlot terminal222) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part222_28 : Segment (row222.fastSlot terminal222) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part222_32 : Segment (row222.fastSlot terminal222) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part222_36 : Segment (row222.fastSlot terminal222) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part222_40 : Segment (row222.fastSlot terminal222) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part222_44 : Segment (row222.fastSlot terminal222) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part222_48 : Segment (row222.fastSlot terminal222) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part222_52 : Segment (row222.fastSlot terminal222) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part222_56 : Segment (row222.fastSlot terminal222) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part222_60 : Segment (row222.fastSlot terminal222) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay222 : row222.run terminal222 = true :=
  row222.run_of_fast_segment (by decide) terminal222 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part222_0 part222_4) (combine part222_8 part222_12)) (combine (combine part222_16 part222_20) (combine part222_24 part222_28))) (combine (combine (combine part222_32 part222_36) (combine part222_40 part222_44)) (combine (combine part222_48 part222_52) (combine part222_56 part222_60))))

end Levine.RankThreeLowCharts
