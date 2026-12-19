import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data17

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal299 (_ : Nat) (_ : List Nat) := false

theorem tags299 : row299.agrees = true := by kernel_check_true

private theorem part299_0 : Segment (row299.fastSlot terminal299) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part299_4 : Segment (row299.fastSlot terminal299) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part299_8 : Segment (row299.fastSlot terminal299) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part299_12 : Segment (row299.fastSlot terminal299) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part299_16 : Segment (row299.fastSlot terminal299) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part299_20 : Segment (row299.fastSlot terminal299) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part299_24 : Segment (row299.fastSlot terminal299) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part299_28 : Segment (row299.fastSlot terminal299) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part299_32 : Segment (row299.fastSlot terminal299) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part299_36 : Segment (row299.fastSlot terminal299) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part299_40 : Segment (row299.fastSlot terminal299) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part299_44 : Segment (row299.fastSlot terminal299) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part299_48 : Segment (row299.fastSlot terminal299) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part299_52 : Segment (row299.fastSlot terminal299) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part299_56 : Segment (row299.fastSlot terminal299) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part299_60 : Segment (row299.fastSlot terminal299) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay299 : row299.run terminal299 = true :=
  row299.run_of_fast_segment (by decide) terminal299 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part299_0 part299_4) (combine part299_8 part299_12)) (combine (combine part299_16 part299_20) (combine part299_24 part299_28))) (combine (combine (combine part299_32 part299_36) (combine part299_40 part299_44)) (combine (combine part299_48 part299_52) (combine part299_56 part299_60))))

end Levine.RankThreeLowCharts
