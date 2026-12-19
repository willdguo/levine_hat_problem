import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data31

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal530 (_ : Nat) (_ : List Nat) := false

theorem tags530 : row530.agrees = true := by kernel_check_true

private theorem part530_0 : Segment (row530.fastSlot terminal530) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part530_4 : Segment (row530.fastSlot terminal530) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part530_8 : Segment (row530.fastSlot terminal530) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part530_12 : Segment (row530.fastSlot terminal530) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part530_16 : Segment (row530.fastSlot terminal530) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part530_20 : Segment (row530.fastSlot terminal530) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part530_24 : Segment (row530.fastSlot terminal530) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part530_28 : Segment (row530.fastSlot terminal530) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part530_32 : Segment (row530.fastSlot terminal530) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part530_36 : Segment (row530.fastSlot terminal530) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part530_40 : Segment (row530.fastSlot terminal530) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part530_44 : Segment (row530.fastSlot terminal530) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part530_48 : Segment (row530.fastSlot terminal530) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part530_52 : Segment (row530.fastSlot terminal530) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part530_56 : Segment (row530.fastSlot terminal530) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part530_60 : Segment (row530.fastSlot terminal530) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay530 : row530.run terminal530 = true :=
  row530.run_of_fast_segment (by decide) terminal530 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part530_0 part530_4) (combine part530_8 part530_12)) (combine (combine part530_16 part530_20) (combine part530_24 part530_28))) (combine (combine (combine part530_32 part530_36) (combine part530_40 part530_44)) (combine (combine part530_48 part530_52) (combine part530_56 part530_60))))

end Levine.RankThreeLowCharts
