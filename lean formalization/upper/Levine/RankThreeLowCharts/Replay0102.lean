import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data07

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal102 (_ : Nat) (_ : List Nat) := false

theorem tags102 : row102.agrees = true := by kernel_check_true

private theorem part102_0 : Segment (row102.fastSlot terminal102) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part102_4 : Segment (row102.fastSlot terminal102) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part102_8 : Segment (row102.fastSlot terminal102) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part102_12 : Segment (row102.fastSlot terminal102) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part102_16 : Segment (row102.fastSlot terminal102) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part102_20 : Segment (row102.fastSlot terminal102) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part102_24 : Segment (row102.fastSlot terminal102) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part102_28 : Segment (row102.fastSlot terminal102) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part102_32 : Segment (row102.fastSlot terminal102) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part102_36 : Segment (row102.fastSlot terminal102) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part102_40 : Segment (row102.fastSlot terminal102) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part102_44 : Segment (row102.fastSlot terminal102) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part102_48 : Segment (row102.fastSlot terminal102) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part102_52 : Segment (row102.fastSlot terminal102) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part102_56 : Segment (row102.fastSlot terminal102) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part102_60 : Segment (row102.fastSlot terminal102) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay102 : row102.run terminal102 = true :=
  row102.run_of_fast_segment (by decide) terminal102 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part102_0 part102_4) (combine part102_8 part102_12)) (combine (combine part102_16 part102_20) (combine part102_24 part102_28))) (combine (combine (combine part102_32 part102_36) (combine part102_40 part102_44)) (combine (combine part102_48 part102_52) (combine part102_56 part102_60))))

end Levine.RankThreeLowCharts
