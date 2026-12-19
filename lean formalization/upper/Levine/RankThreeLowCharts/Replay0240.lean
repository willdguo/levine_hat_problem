import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data13

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal240 (_ : Nat) (_ : List Nat) := false

theorem tags240 : row240.agrees = true := by kernel_check_true

private theorem part240_0 : Segment (row240.fastSlot terminal240) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part240_4 : Segment (row240.fastSlot terminal240) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part240_8 : Segment (row240.fastSlot terminal240) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part240_12 : Segment (row240.fastSlot terminal240) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part240_16 : Segment (row240.fastSlot terminal240) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part240_20 : Segment (row240.fastSlot terminal240) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part240_24 : Segment (row240.fastSlot terminal240) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part240_28 : Segment (row240.fastSlot terminal240) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part240_32 : Segment (row240.fastSlot terminal240) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part240_36 : Segment (row240.fastSlot terminal240) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part240_40 : Segment (row240.fastSlot terminal240) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part240_44 : Segment (row240.fastSlot terminal240) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part240_48 : Segment (row240.fastSlot terminal240) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part240_52 : Segment (row240.fastSlot terminal240) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part240_56 : Segment (row240.fastSlot terminal240) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part240_60 : Segment (row240.fastSlot terminal240) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay240 : row240.run terminal240 = true :=
  row240.run_of_fast_segment (by decide) terminal240 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part240_0 part240_4) (combine part240_8 part240_12)) (combine (combine part240_16 part240_20) (combine part240_24 part240_28))) (combine (combine (combine part240_32 part240_36) (combine part240_40 part240_44)) (combine (combine part240_48 part240_52) (combine part240_56 part240_60))))

end Levine.RankThreeLowCharts
