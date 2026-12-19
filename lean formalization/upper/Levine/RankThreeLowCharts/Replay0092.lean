import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data06

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal92 (_ : Nat) (_ : List Nat) := false

theorem tags92 : row92.agrees = true := by kernel_check_true

private theorem part92_0 : Segment (row92.fastSlot terminal92) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part92_4 : Segment (row92.fastSlot terminal92) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part92_8 : Segment (row92.fastSlot terminal92) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part92_12 : Segment (row92.fastSlot terminal92) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part92_16 : Segment (row92.fastSlot terminal92) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part92_20 : Segment (row92.fastSlot terminal92) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part92_24 : Segment (row92.fastSlot terminal92) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part92_28 : Segment (row92.fastSlot terminal92) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part92_32 : Segment (row92.fastSlot terminal92) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part92_36 : Segment (row92.fastSlot terminal92) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part92_40 : Segment (row92.fastSlot terminal92) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part92_44 : Segment (row92.fastSlot terminal92) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part92_48 : Segment (row92.fastSlot terminal92) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part92_52 : Segment (row92.fastSlot terminal92) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part92_56 : Segment (row92.fastSlot terminal92) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part92_60 : Segment (row92.fastSlot terminal92) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay92 : row92.run terminal92 = true :=
  row92.run_of_fast_segment (by decide) terminal92 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part92_0 part92_4) (combine part92_8 part92_12)) (combine (combine part92_16 part92_20) (combine part92_24 part92_28))) (combine (combine (combine part92_32 part92_36) (combine part92_40 part92_44)) (combine (combine part92_48 part92_52) (combine part92_56 part92_60))))

end Levine.RankThreeLowCharts
