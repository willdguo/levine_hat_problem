import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data17

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal297 (_ : Nat) (_ : List Nat) := false

theorem tags297 : row297.agrees = true := by kernel_check_true

private theorem part297_0 : Segment (row297.fastSlot terminal297) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part297_4 : Segment (row297.fastSlot terminal297) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part297_8 : Segment (row297.fastSlot terminal297) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part297_12 : Segment (row297.fastSlot terminal297) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part297_16 : Segment (row297.fastSlot terminal297) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part297_20 : Segment (row297.fastSlot terminal297) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part297_24 : Segment (row297.fastSlot terminal297) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part297_28 : Segment (row297.fastSlot terminal297) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part297_32 : Segment (row297.fastSlot terminal297) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part297_36 : Segment (row297.fastSlot terminal297) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part297_40 : Segment (row297.fastSlot terminal297) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part297_44 : Segment (row297.fastSlot terminal297) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part297_48 : Segment (row297.fastSlot terminal297) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part297_52 : Segment (row297.fastSlot terminal297) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part297_56 : Segment (row297.fastSlot terminal297) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part297_60 : Segment (row297.fastSlot terminal297) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay297 : row297.run terminal297 = true :=
  row297.run_of_fast_segment (by decide) terminal297 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part297_0 part297_4) (combine part297_8 part297_12)) (combine (combine part297_16 part297_20) (combine part297_24 part297_28))) (combine (combine (combine part297_32 part297_36) (combine part297_40 part297_44)) (combine (combine part297_48 part297_52) (combine part297_56 part297_60))))

end Levine.RankThreeLowCharts
