import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data09

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal128 (_ : Nat) (_ : List Nat) := false

theorem tags128 : row128.agrees = true := by kernel_check_true

private theorem part128_0 : Segment (row128.fastSlot terminal128) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part128_4 : Segment (row128.fastSlot terminal128) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part128_8 : Segment (row128.fastSlot terminal128) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part128_12 : Segment (row128.fastSlot terminal128) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part128_16 : Segment (row128.fastSlot terminal128) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part128_20 : Segment (row128.fastSlot terminal128) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part128_24 : Segment (row128.fastSlot terminal128) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part128_28 : Segment (row128.fastSlot terminal128) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part128_32 : Segment (row128.fastSlot terminal128) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part128_36 : Segment (row128.fastSlot terminal128) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part128_40 : Segment (row128.fastSlot terminal128) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part128_44 : Segment (row128.fastSlot terminal128) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part128_48 : Segment (row128.fastSlot terminal128) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part128_52 : Segment (row128.fastSlot terminal128) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part128_56 : Segment (row128.fastSlot terminal128) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part128_60 : Segment (row128.fastSlot terminal128) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay128 : row128.run terminal128 = true :=
  row128.run_of_fast_segment (by decide) terminal128 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part128_0 part128_4) (combine part128_8 part128_12)) (combine (combine part128_16 part128_20) (combine part128_24 part128_28))) (combine (combine (combine part128_32 part128_36) (combine part128_40 part128_44)) (combine (combine part128_48 part128_52) (combine part128_56 part128_60))))

end Levine.RankThreeLowCharts
