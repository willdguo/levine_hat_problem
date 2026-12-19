import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data10

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal148 (_ : Nat) (_ : List Nat) := false

theorem tags148 : row148.agrees = true := by kernel_check_true

private theorem part148_0 : Segment (row148.fastSlot terminal148) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part148_4 : Segment (row148.fastSlot terminal148) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part148_8 : Segment (row148.fastSlot terminal148) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part148_12 : Segment (row148.fastSlot terminal148) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part148_16 : Segment (row148.fastSlot terminal148) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part148_20 : Segment (row148.fastSlot terminal148) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part148_24 : Segment (row148.fastSlot terminal148) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part148_28 : Segment (row148.fastSlot terminal148) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part148_32 : Segment (row148.fastSlot terminal148) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part148_36 : Segment (row148.fastSlot terminal148) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part148_40 : Segment (row148.fastSlot terminal148) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part148_44 : Segment (row148.fastSlot terminal148) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part148_48 : Segment (row148.fastSlot terminal148) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part148_52 : Segment (row148.fastSlot terminal148) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part148_56 : Segment (row148.fastSlot terminal148) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part148_60 : Segment (row148.fastSlot terminal148) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay148 : row148.run terminal148 = true :=
  row148.run_of_fast_segment (by decide) terminal148 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part148_0 part148_4) (combine part148_8 part148_12)) (combine (combine part148_16 part148_20) (combine part148_24 part148_28))) (combine (combine (combine part148_32 part148_36) (combine part148_40 part148_44)) (combine (combine part148_48 part148_52) (combine part148_56 part148_60))))

end Levine.RankThreeLowCharts
