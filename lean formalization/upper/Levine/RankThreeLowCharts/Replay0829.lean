import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data41

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal829 (_ : Nat) (_ : List Nat) := false

theorem tags829 : row829.agrees = true := by kernel_check_true

private theorem part829_0 : Segment (row829.fastSlot terminal829) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part829_4 : Segment (row829.fastSlot terminal829) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part829_8 : Segment (row829.fastSlot terminal829) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part829_12 : Segment (row829.fastSlot terminal829) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part829_16 : Segment (row829.fastSlot terminal829) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part829_20 : Segment (row829.fastSlot terminal829) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part829_24 : Segment (row829.fastSlot terminal829) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part829_28 : Segment (row829.fastSlot terminal829) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part829_32 : Segment (row829.fastSlot terminal829) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part829_36 : Segment (row829.fastSlot terminal829) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part829_40 : Segment (row829.fastSlot terminal829) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part829_44 : Segment (row829.fastSlot terminal829) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part829_48 : Segment (row829.fastSlot terminal829) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part829_52 : Segment (row829.fastSlot terminal829) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part829_56 : Segment (row829.fastSlot terminal829) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part829_60 : Segment (row829.fastSlot terminal829) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay829 : row829.run terminal829 = true :=
  row829.run_of_fast_segment (by decide) terminal829 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part829_0 part829_4) (combine part829_8 part829_12)) (combine (combine part829_16 part829_20) (combine part829_24 part829_28))) (combine (combine (combine part829_32 part829_36) (combine part829_40 part829_44)) (combine (combine part829_48 part829_52) (combine part829_56 part829_60))))

end Levine.RankThreeLowCharts
