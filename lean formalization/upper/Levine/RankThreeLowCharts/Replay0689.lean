import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data38

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal689 (_ : Nat) (_ : List Nat) := false

theorem tags689 : row689.agrees = true := by kernel_check_true

private theorem part689_0 : Segment (row689.fastSlot terminal689) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part689_4 : Segment (row689.fastSlot terminal689) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part689_8 : Segment (row689.fastSlot terminal689) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part689_12 : Segment (row689.fastSlot terminal689) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part689_16 : Segment (row689.fastSlot terminal689) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part689_20 : Segment (row689.fastSlot terminal689) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part689_24 : Segment (row689.fastSlot terminal689) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part689_28 : Segment (row689.fastSlot terminal689) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part689_32 : Segment (row689.fastSlot terminal689) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part689_36 : Segment (row689.fastSlot terminal689) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part689_40 : Segment (row689.fastSlot terminal689) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part689_44 : Segment (row689.fastSlot terminal689) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part689_48 : Segment (row689.fastSlot terminal689) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part689_52 : Segment (row689.fastSlot terminal689) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part689_56 : Segment (row689.fastSlot terminal689) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part689_60 : Segment (row689.fastSlot terminal689) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay689 : row689.run terminal689 = true :=
  row689.run_of_fast_segment (by decide) terminal689 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part689_0 part689_4) (combine part689_8 part689_12)) (combine (combine part689_16 part689_20) (combine part689_24 part689_28))) (combine (combine (combine part689_32 part689_36) (combine part689_40 part689_44)) (combine (combine part689_48 part689_52) (combine part689_56 part689_60))))

end Levine.RankThreeLowCharts
