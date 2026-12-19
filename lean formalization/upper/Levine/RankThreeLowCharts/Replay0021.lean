import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data01

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal21 (_ : Nat) (_ : List Nat) := false

theorem tags21 : row21.agrees = true := by kernel_check_true

private theorem part21_0 : Segment (row21.fastSlot terminal21) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part21_4 : Segment (row21.fastSlot terminal21) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part21_8 : Segment (row21.fastSlot terminal21) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part21_12 : Segment (row21.fastSlot terminal21) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part21_16 : Segment (row21.fastSlot terminal21) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part21_20 : Segment (row21.fastSlot terminal21) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part21_24 : Segment (row21.fastSlot terminal21) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part21_28 : Segment (row21.fastSlot terminal21) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part21_32 : Segment (row21.fastSlot terminal21) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part21_36 : Segment (row21.fastSlot terminal21) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part21_40 : Segment (row21.fastSlot terminal21) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part21_44 : Segment (row21.fastSlot terminal21) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part21_48 : Segment (row21.fastSlot terminal21) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part21_52 : Segment (row21.fastSlot terminal21) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part21_56 : Segment (row21.fastSlot terminal21) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part21_60 : Segment (row21.fastSlot terminal21) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay21 : row21.run terminal21 = true :=
  row21.run_of_fast_segment (by decide) terminal21 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part21_0 part21_4) (combine part21_8 part21_12)) (combine (combine part21_16 part21_20) (combine part21_24 part21_28))) (combine (combine (combine part21_32 part21_36) (combine part21_40 part21_44)) (combine (combine part21_48 part21_52) (combine part21_56 part21_60))))

end Levine.RankThreeLowCharts
