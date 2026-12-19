import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data02

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal35 (_ : Nat) (_ : List Nat) := false

theorem tags35 : row35.agrees = true := by kernel_check_true

private theorem part35_0 : Segment (row35.fastSlot terminal35) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part35_4 : Segment (row35.fastSlot terminal35) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part35_8 : Segment (row35.fastSlot terminal35) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part35_12 : Segment (row35.fastSlot terminal35) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part35_16 : Segment (row35.fastSlot terminal35) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part35_20 : Segment (row35.fastSlot terminal35) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part35_24 : Segment (row35.fastSlot terminal35) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part35_28 : Segment (row35.fastSlot terminal35) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part35_32 : Segment (row35.fastSlot terminal35) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part35_36 : Segment (row35.fastSlot terminal35) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part35_40 : Segment (row35.fastSlot terminal35) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part35_44 : Segment (row35.fastSlot terminal35) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part35_48 : Segment (row35.fastSlot terminal35) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part35_52 : Segment (row35.fastSlot terminal35) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part35_56 : Segment (row35.fastSlot terminal35) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part35_60 : Segment (row35.fastSlot terminal35) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay35 : row35.run terminal35 = true :=
  row35.run_of_fast_segment (by decide) terminal35 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part35_0 part35_4) (combine part35_8 part35_12)) (combine (combine part35_16 part35_20) (combine part35_24 part35_28))) (combine (combine (combine part35_32 part35_36) (combine part35_40 part35_44)) (combine (combine part35_48 part35_52) (combine part35_56 part35_60))))

end Levine.RankThreeLowCharts
