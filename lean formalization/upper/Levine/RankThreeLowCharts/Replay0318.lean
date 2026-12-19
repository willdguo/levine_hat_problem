import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data18

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal318 (_ : Nat) (_ : List Nat) := false

theorem tags318 : row318.agrees = true := by kernel_check_true

private theorem part318_0 : Segment (row318.fastSlot terminal318) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part318_4 : Segment (row318.fastSlot terminal318) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part318_8 : Segment (row318.fastSlot terminal318) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part318_12 : Segment (row318.fastSlot terminal318) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part318_16 : Segment (row318.fastSlot terminal318) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part318_20 : Segment (row318.fastSlot terminal318) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part318_24 : Segment (row318.fastSlot terminal318) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part318_28 : Segment (row318.fastSlot terminal318) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part318_32 : Segment (row318.fastSlot terminal318) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part318_36 : Segment (row318.fastSlot terminal318) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part318_40 : Segment (row318.fastSlot terminal318) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part318_44 : Segment (row318.fastSlot terminal318) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part318_48 : Segment (row318.fastSlot terminal318) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part318_52 : Segment (row318.fastSlot terminal318) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part318_56 : Segment (row318.fastSlot terminal318) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part318_60 : Segment (row318.fastSlot terminal318) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay318 : row318.run terminal318 = true :=
  row318.run_of_fast_segment (by decide) terminal318 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part318_0 part318_4) (combine part318_8 part318_12)) (combine (combine part318_16 part318_20) (combine part318_24 part318_28))) (combine (combine (combine part318_32 part318_36) (combine part318_40 part318_44)) (combine (combine part318_48 part318_52) (combine part318_56 part318_60))))

end Levine.RankThreeLowCharts
