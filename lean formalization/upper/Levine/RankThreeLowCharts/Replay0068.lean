import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data04

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal68 (_ : Nat) (_ : List Nat) := false

theorem tags68 : row68.agrees = true := by kernel_check_true

private theorem part68_0 : Segment (row68.fastSlot terminal68) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part68_4 : Segment (row68.fastSlot terminal68) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part68_8 : Segment (row68.fastSlot terminal68) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part68_12 : Segment (row68.fastSlot terminal68) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part68_16 : Segment (row68.fastSlot terminal68) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part68_20 : Segment (row68.fastSlot terminal68) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part68_24 : Segment (row68.fastSlot terminal68) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part68_28 : Segment (row68.fastSlot terminal68) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part68_32 : Segment (row68.fastSlot terminal68) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part68_36 : Segment (row68.fastSlot terminal68) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part68_40 : Segment (row68.fastSlot terminal68) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part68_44 : Segment (row68.fastSlot terminal68) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part68_48 : Segment (row68.fastSlot terminal68) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part68_52 : Segment (row68.fastSlot terminal68) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part68_56 : Segment (row68.fastSlot terminal68) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part68_60 : Segment (row68.fastSlot terminal68) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay68 : row68.run terminal68 = true :=
  row68.run_of_fast_segment (by decide) terminal68 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part68_0 part68_4) (combine part68_8 part68_12)) (combine (combine part68_16 part68_20) (combine part68_24 part68_28))) (combine (combine (combine part68_32 part68_36) (combine part68_40 part68_44)) (combine (combine part68_48 part68_52) (combine part68_56 part68_60))))

end Levine.RankThreeLowCharts
