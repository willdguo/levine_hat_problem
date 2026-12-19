import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data19

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal319 (_ : Nat) (_ : List Nat) := false

theorem tags319 : row319.agrees = true := by kernel_check_true

private theorem part319_0 : Segment (row319.fastSlot terminal319) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part319_4 : Segment (row319.fastSlot terminal319) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part319_8 : Segment (row319.fastSlot terminal319) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part319_12 : Segment (row319.fastSlot terminal319) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part319_16 : Segment (row319.fastSlot terminal319) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part319_20 : Segment (row319.fastSlot terminal319) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part319_24 : Segment (row319.fastSlot terminal319) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part319_28 : Segment (row319.fastSlot terminal319) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part319_32 : Segment (row319.fastSlot terminal319) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part319_36 : Segment (row319.fastSlot terminal319) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part319_40 : Segment (row319.fastSlot terminal319) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part319_44 : Segment (row319.fastSlot terminal319) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part319_48 : Segment (row319.fastSlot terminal319) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part319_52 : Segment (row319.fastSlot terminal319) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part319_56 : Segment (row319.fastSlot terminal319) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part319_60 : Segment (row319.fastSlot terminal319) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay319 : row319.run terminal319 = true :=
  row319.run_of_fast_segment (by decide) terminal319 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part319_0 part319_4) (combine part319_8 part319_12)) (combine (combine part319_16 part319_20) (combine part319_24 part319_28))) (combine (combine (combine part319_32 part319_36) (combine part319_40 part319_44)) (combine (combine part319_48 part319_52) (combine part319_56 part319_60))))

end Levine.RankThreeLowCharts
