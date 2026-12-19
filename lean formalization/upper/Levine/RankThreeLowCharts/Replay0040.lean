import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data02

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal40 (_ : Nat) (_ : List Nat) := false

theorem tags40 : row40.agrees = true := by kernel_check_true

private theorem part40_0 : Segment (row40.fastSlot terminal40) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part40_4 : Segment (row40.fastSlot terminal40) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part40_8 : Segment (row40.fastSlot terminal40) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part40_12 : Segment (row40.fastSlot terminal40) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part40_16 : Segment (row40.fastSlot terminal40) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part40_20 : Segment (row40.fastSlot terminal40) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part40_24 : Segment (row40.fastSlot terminal40) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part40_28 : Segment (row40.fastSlot terminal40) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part40_32 : Segment (row40.fastSlot terminal40) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part40_36 : Segment (row40.fastSlot terminal40) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part40_40 : Segment (row40.fastSlot terminal40) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part40_44 : Segment (row40.fastSlot terminal40) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part40_48 : Segment (row40.fastSlot terminal40) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part40_52 : Segment (row40.fastSlot terminal40) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part40_56 : Segment (row40.fastSlot terminal40) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part40_60 : Segment (row40.fastSlot terminal40) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay40 : row40.run terminal40 = true :=
  row40.run_of_fast_segment (by decide) terminal40 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part40_0 part40_4) (combine part40_8 part40_12)) (combine (combine part40_16 part40_20) (combine part40_24 part40_28))) (combine (combine (combine part40_32 part40_36) (combine part40_40 part40_44)) (combine (combine part40_48 part40_52) (combine part40_56 part40_60))))

end Levine.RankThreeLowCharts
