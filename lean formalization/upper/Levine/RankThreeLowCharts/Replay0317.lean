import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data18

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal317 (_ : Nat) (_ : List Nat) := false

theorem tags317 : row317.agrees = true := by kernel_check_true

private theorem part317_0 : Segment (row317.fastSlot terminal317) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part317_4 : Segment (row317.fastSlot terminal317) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part317_8 : Segment (row317.fastSlot terminal317) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part317_12 : Segment (row317.fastSlot terminal317) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part317_16 : Segment (row317.fastSlot terminal317) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part317_20 : Segment (row317.fastSlot terminal317) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part317_24 : Segment (row317.fastSlot terminal317) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part317_28 : Segment (row317.fastSlot terminal317) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part317_32 : Segment (row317.fastSlot terminal317) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part317_36 : Segment (row317.fastSlot terminal317) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part317_40 : Segment (row317.fastSlot terminal317) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part317_44 : Segment (row317.fastSlot terminal317) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part317_48 : Segment (row317.fastSlot terminal317) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part317_52 : Segment (row317.fastSlot terminal317) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part317_56 : Segment (row317.fastSlot terminal317) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part317_60 : Segment (row317.fastSlot terminal317) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay317 : row317.run terminal317 = true :=
  row317.run_of_fast_segment (by decide) terminal317 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part317_0 part317_4) (combine part317_8 part317_12)) (combine (combine part317_16 part317_20) (combine part317_24 part317_28))) (combine (combine (combine part317_32 part317_36) (combine part317_40 part317_44)) (combine (combine part317_48 part317_52) (combine part317_56 part317_60))))

end Levine.RankThreeLowCharts
