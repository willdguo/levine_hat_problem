import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data40

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal794 (_ : Nat) (_ : List Nat) := false

theorem tags794 : row794.agrees = true := by kernel_check_true

private theorem part794_0 : Segment (row794.fastSlot terminal794) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part794_4 : Segment (row794.fastSlot terminal794) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part794_8 : Segment (row794.fastSlot terminal794) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part794_12 : Segment (row794.fastSlot terminal794) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part794_16 : Segment (row794.fastSlot terminal794) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part794_20 : Segment (row794.fastSlot terminal794) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part794_24 : Segment (row794.fastSlot terminal794) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part794_28 : Segment (row794.fastSlot terminal794) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part794_32 : Segment (row794.fastSlot terminal794) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part794_36 : Segment (row794.fastSlot terminal794) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part794_40 : Segment (row794.fastSlot terminal794) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part794_44 : Segment (row794.fastSlot terminal794) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part794_48 : Segment (row794.fastSlot terminal794) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part794_52 : Segment (row794.fastSlot terminal794) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part794_56 : Segment (row794.fastSlot terminal794) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part794_60 : Segment (row794.fastSlot terminal794) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay794 : row794.run terminal794 = true :=
  row794.run_of_fast_segment (by decide) terminal794 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part794_0 part794_4) (combine part794_8 part794_12)) (combine (combine part794_16 part794_20) (combine part794_24 part794_28))) (combine (combine (combine part794_32 part794_36) (combine part794_40 part794_44)) (combine (combine part794_48 part794_52) (combine part794_56 part794_60))))

end Levine.RankThreeLowCharts
