import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data20

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal344 (_ : Nat) (_ : List Nat) := false

theorem tags344 : row344.agrees = true := by kernel_check_true

private theorem part344_0 : Segment (row344.fastSlot terminal344) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part344_4 : Segment (row344.fastSlot terminal344) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part344_8 : Segment (row344.fastSlot terminal344) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part344_12 : Segment (row344.fastSlot terminal344) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part344_16 : Segment (row344.fastSlot terminal344) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part344_20 : Segment (row344.fastSlot terminal344) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part344_24 : Segment (row344.fastSlot terminal344) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part344_28 : Segment (row344.fastSlot terminal344) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part344_32 : Segment (row344.fastSlot terminal344) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part344_36 : Segment (row344.fastSlot terminal344) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part344_40 : Segment (row344.fastSlot terminal344) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part344_44 : Segment (row344.fastSlot terminal344) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part344_48 : Segment (row344.fastSlot terminal344) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part344_52 : Segment (row344.fastSlot terminal344) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part344_56 : Segment (row344.fastSlot terminal344) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part344_60 : Segment (row344.fastSlot terminal344) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay344 : row344.run terminal344 = true :=
  row344.run_of_fast_segment (by decide) terminal344 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part344_0 part344_4) (combine part344_8 part344_12)) (combine (combine part344_16 part344_20) (combine part344_24 part344_28))) (combine (combine (combine part344_32 part344_36) (combine part344_40 part344_44)) (combine (combine part344_48 part344_52) (combine part344_56 part344_60))))

end Levine.RankThreeLowCharts
