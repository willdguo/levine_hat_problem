import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data31

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal535 (_ : Nat) (_ : List Nat) := false

theorem tags535 : row535.agrees = true := by kernel_check_true

private theorem part535_0 : Segment (row535.fastSlot terminal535) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part535_4 : Segment (row535.fastSlot terminal535) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part535_8 : Segment (row535.fastSlot terminal535) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part535_12 : Segment (row535.fastSlot terminal535) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part535_16 : Segment (row535.fastSlot terminal535) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part535_20 : Segment (row535.fastSlot terminal535) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part535_24 : Segment (row535.fastSlot terminal535) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part535_28 : Segment (row535.fastSlot terminal535) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part535_32 : Segment (row535.fastSlot terminal535) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part535_36 : Segment (row535.fastSlot terminal535) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part535_40 : Segment (row535.fastSlot terminal535) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part535_44 : Segment (row535.fastSlot terminal535) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part535_48 : Segment (row535.fastSlot terminal535) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part535_52 : Segment (row535.fastSlot terminal535) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part535_56 : Segment (row535.fastSlot terminal535) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part535_60 : Segment (row535.fastSlot terminal535) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay535 : row535.run terminal535 = true :=
  row535.run_of_fast_segment (by decide) terminal535 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part535_0 part535_4) (combine part535_8 part535_12)) (combine (combine part535_16 part535_20) (combine part535_24 part535_28))) (combine (combine (combine part535_32 part535_36) (combine part535_40 part535_44)) (combine (combine part535_48 part535_52) (combine part535_56 part535_60))))

end Levine.RankThreeLowCharts
