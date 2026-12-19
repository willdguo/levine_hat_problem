import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data19

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal321 (_ : Nat) (_ : List Nat) := false

theorem tags321 : row321.agrees = true := by kernel_check_true

private theorem part321_0 : Segment (row321.fastSlot terminal321) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part321_4 : Segment (row321.fastSlot terminal321) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part321_8 : Segment (row321.fastSlot terminal321) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part321_12 : Segment (row321.fastSlot terminal321) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part321_16 : Segment (row321.fastSlot terminal321) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part321_20 : Segment (row321.fastSlot terminal321) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part321_24 : Segment (row321.fastSlot terminal321) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part321_28 : Segment (row321.fastSlot terminal321) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part321_32 : Segment (row321.fastSlot terminal321) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part321_36 : Segment (row321.fastSlot terminal321) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part321_40 : Segment (row321.fastSlot terminal321) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part321_44 : Segment (row321.fastSlot terminal321) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part321_48 : Segment (row321.fastSlot terminal321) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part321_52 : Segment (row321.fastSlot terminal321) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part321_56 : Segment (row321.fastSlot terminal321) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part321_60 : Segment (row321.fastSlot terminal321) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay321 : row321.run terminal321 = true :=
  row321.run_of_fast_segment (by decide) terminal321 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part321_0 part321_4) (combine part321_8 part321_12)) (combine (combine part321_16 part321_20) (combine part321_24 part321_28))) (combine (combine (combine part321_32 part321_36) (combine part321_40 part321_44)) (combine (combine part321_48 part321_52) (combine part321_56 part321_60))))

end Levine.RankThreeLowCharts
