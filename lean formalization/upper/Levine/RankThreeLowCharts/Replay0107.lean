import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data07

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal107 (_ : Nat) (_ : List Nat) := false

theorem tags107 : row107.agrees = true := by kernel_check_true

private theorem part107_0 : Segment (row107.fastSlot terminal107) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part107_4 : Segment (row107.fastSlot terminal107) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part107_8 : Segment (row107.fastSlot terminal107) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part107_12 : Segment (row107.fastSlot terminal107) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part107_16 : Segment (row107.fastSlot terminal107) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part107_20 : Segment (row107.fastSlot terminal107) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part107_24 : Segment (row107.fastSlot terminal107) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part107_28 : Segment (row107.fastSlot terminal107) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part107_32 : Segment (row107.fastSlot terminal107) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part107_36 : Segment (row107.fastSlot terminal107) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part107_40 : Segment (row107.fastSlot terminal107) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part107_44 : Segment (row107.fastSlot terminal107) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part107_48 : Segment (row107.fastSlot terminal107) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part107_52 : Segment (row107.fastSlot terminal107) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part107_56 : Segment (row107.fastSlot terminal107) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part107_60 : Segment (row107.fastSlot terminal107) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay107 : row107.run terminal107 = true :=
  row107.run_of_fast_segment (by decide) terminal107 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part107_0 part107_4) (combine part107_8 part107_12)) (combine (combine part107_16 part107_20) (combine part107_24 part107_28))) (combine (combine (combine part107_32 part107_36) (combine part107_40 part107_44)) (combine (combine part107_48 part107_52) (combine part107_56 part107_60))))

end Levine.RankThreeLowCharts
