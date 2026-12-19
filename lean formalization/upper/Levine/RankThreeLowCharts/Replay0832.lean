import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data41

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal832 (_ : Nat) (_ : List Nat) := false

theorem tags832 : row832.agrees = true := by kernel_check_true

private theorem part832_0 : Segment (row832.fastSlot terminal832) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part832_4 : Segment (row832.fastSlot terminal832) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part832_8 : Segment (row832.fastSlot terminal832) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part832_12 : Segment (row832.fastSlot terminal832) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part832_16 : Segment (row832.fastSlot terminal832) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part832_20 : Segment (row832.fastSlot terminal832) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part832_24 : Segment (row832.fastSlot terminal832) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part832_28 : Segment (row832.fastSlot terminal832) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part832_32 : Segment (row832.fastSlot terminal832) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part832_36 : Segment (row832.fastSlot terminal832) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part832_40 : Segment (row832.fastSlot terminal832) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part832_44 : Segment (row832.fastSlot terminal832) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part832_48 : Segment (row832.fastSlot terminal832) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part832_52 : Segment (row832.fastSlot terminal832) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part832_56 : Segment (row832.fastSlot terminal832) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part832_60 : Segment (row832.fastSlot terminal832) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay832 : row832.run terminal832 = true :=
  row832.run_of_fast_segment (by decide) terminal832 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part832_0 part832_4) (combine part832_8 part832_12)) (combine (combine part832_16 part832_20) (combine part832_24 part832_28))) (combine (combine (combine part832_32 part832_36) (combine part832_40 part832_44)) (combine (combine part832_48 part832_52) (combine part832_56 part832_60))))

end Levine.RankThreeLowCharts
