import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data13

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal244 (_ : Nat) (_ : List Nat) := false

theorem tags244 : row244.agrees = true := by kernel_check_true

private theorem part244_0 : Segment (row244.fastSlot terminal244) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part244_4 : Segment (row244.fastSlot terminal244) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part244_8 : Segment (row244.fastSlot terminal244) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part244_12 : Segment (row244.fastSlot terminal244) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part244_16 : Segment (row244.fastSlot terminal244) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part244_20 : Segment (row244.fastSlot terminal244) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part244_24 : Segment (row244.fastSlot terminal244) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part244_28 : Segment (row244.fastSlot terminal244) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part244_32 : Segment (row244.fastSlot terminal244) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part244_36 : Segment (row244.fastSlot terminal244) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part244_40 : Segment (row244.fastSlot terminal244) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part244_44 : Segment (row244.fastSlot terminal244) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part244_48 : Segment (row244.fastSlot terminal244) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part244_52 : Segment (row244.fastSlot terminal244) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part244_56 : Segment (row244.fastSlot terminal244) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part244_60 : Segment (row244.fastSlot terminal244) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay244 : row244.run terminal244 = true :=
  row244.run_of_fast_segment (by decide) terminal244 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part244_0 part244_4) (combine part244_8 part244_12)) (combine (combine part244_16 part244_20) (combine part244_24 part244_28))) (combine (combine (combine part244_32 part244_36) (combine part244_40 part244_44)) (combine (combine part244_48 part244_52) (combine part244_56 part244_60))))

end Levine.RankThreeLowCharts
