import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data12

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal220 (_ : Nat) (_ : List Nat) := false

theorem tags220 : row220.agrees = true := by kernel_check_true

private theorem part220_0 : Segment (row220.fastSlot terminal220) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part220_4 : Segment (row220.fastSlot terminal220) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part220_8 : Segment (row220.fastSlot terminal220) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part220_12 : Segment (row220.fastSlot terminal220) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part220_16 : Segment (row220.fastSlot terminal220) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part220_20 : Segment (row220.fastSlot terminal220) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part220_24 : Segment (row220.fastSlot terminal220) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part220_28 : Segment (row220.fastSlot terminal220) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part220_32 : Segment (row220.fastSlot terminal220) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part220_36 : Segment (row220.fastSlot terminal220) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part220_40 : Segment (row220.fastSlot terminal220) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part220_44 : Segment (row220.fastSlot terminal220) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part220_48 : Segment (row220.fastSlot terminal220) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part220_52 : Segment (row220.fastSlot terminal220) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part220_56 : Segment (row220.fastSlot terminal220) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part220_60 : Segment (row220.fastSlot terminal220) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay220 : row220.run terminal220 = true :=
  row220.run_of_fast_segment (by decide) terminal220 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part220_0 part220_4) (combine part220_8 part220_12)) (combine (combine part220_16 part220_20) (combine part220_24 part220_28))) (combine (combine (combine part220_32 part220_36) (combine part220_40 part220_44)) (combine (combine part220_48 part220_52) (combine part220_56 part220_60))))

end Levine.RankThreeLowCharts
