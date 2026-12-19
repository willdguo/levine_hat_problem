import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data20

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal354 (_ : Nat) (_ : List Nat) := false

theorem tags354 : row354.agrees = true := by kernel_check_true

private theorem part354_0 : Segment (row354.fastSlot terminal354) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part354_4 : Segment (row354.fastSlot terminal354) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part354_8 : Segment (row354.fastSlot terminal354) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part354_12 : Segment (row354.fastSlot terminal354) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part354_16 : Segment (row354.fastSlot terminal354) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part354_20 : Segment (row354.fastSlot terminal354) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part354_24 : Segment (row354.fastSlot terminal354) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part354_28 : Segment (row354.fastSlot terminal354) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part354_32 : Segment (row354.fastSlot terminal354) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part354_36 : Segment (row354.fastSlot terminal354) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part354_40 : Segment (row354.fastSlot terminal354) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part354_44 : Segment (row354.fastSlot terminal354) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part354_48 : Segment (row354.fastSlot terminal354) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part354_52 : Segment (row354.fastSlot terminal354) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part354_56 : Segment (row354.fastSlot terminal354) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part354_60 : Segment (row354.fastSlot terminal354) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay354 : row354.run terminal354 = true :=
  row354.run_of_fast_segment (by decide) terminal354 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part354_0 part354_4) (combine part354_8 part354_12)) (combine (combine part354_16 part354_20) (combine part354_24 part354_28))) (combine (combine (combine part354_32 part354_36) (combine part354_40 part354_44)) (combine (combine part354_48 part354_52) (combine part354_56 part354_60))))

end Levine.RankThreeLowCharts
