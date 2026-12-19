import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data02

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal37 (_ : Nat) (_ : List Nat) := false

theorem tags37 : row37.agrees = true := by kernel_check_true

private theorem part37_0 : Segment (row37.fastSlot terminal37) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part37_4 : Segment (row37.fastSlot terminal37) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part37_8 : Segment (row37.fastSlot terminal37) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part37_12 : Segment (row37.fastSlot terminal37) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part37_16 : Segment (row37.fastSlot terminal37) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part37_20 : Segment (row37.fastSlot terminal37) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part37_24 : Segment (row37.fastSlot terminal37) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part37_28 : Segment (row37.fastSlot terminal37) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part37_32 : Segment (row37.fastSlot terminal37) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part37_36 : Segment (row37.fastSlot terminal37) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part37_40 : Segment (row37.fastSlot terminal37) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part37_44 : Segment (row37.fastSlot terminal37) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part37_48 : Segment (row37.fastSlot terminal37) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part37_52 : Segment (row37.fastSlot terminal37) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part37_56 : Segment (row37.fastSlot terminal37) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part37_60 : Segment (row37.fastSlot terminal37) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay37 : row37.run terminal37 = true :=
  row37.run_of_fast_segment (by decide) terminal37 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part37_0 part37_4) (combine part37_8 part37_12)) (combine (combine part37_16 part37_20) (combine part37_24 part37_28))) (combine (combine (combine part37_32 part37_36) (combine part37_40 part37_44)) (combine (combine part37_48 part37_52) (combine part37_56 part37_60))))

end Levine.RankThreeLowCharts
