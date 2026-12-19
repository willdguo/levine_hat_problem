import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data16

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal289 (_ : Nat) (_ : List Nat) := false

theorem tags289 : row289.agrees = true := by kernel_check_true

private theorem part289_0 : Segment (row289.fastSlot terminal289) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part289_4 : Segment (row289.fastSlot terminal289) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part289_8 : Segment (row289.fastSlot terminal289) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part289_12 : Segment (row289.fastSlot terminal289) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part289_16 : Segment (row289.fastSlot terminal289) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part289_20 : Segment (row289.fastSlot terminal289) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part289_24 : Segment (row289.fastSlot terminal289) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part289_28 : Segment (row289.fastSlot terminal289) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part289_32 : Segment (row289.fastSlot terminal289) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part289_36 : Segment (row289.fastSlot terminal289) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part289_40 : Segment (row289.fastSlot terminal289) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part289_44 : Segment (row289.fastSlot terminal289) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part289_48 : Segment (row289.fastSlot terminal289) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part289_52 : Segment (row289.fastSlot terminal289) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part289_56 : Segment (row289.fastSlot terminal289) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part289_60 : Segment (row289.fastSlot terminal289) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay289 : row289.run terminal289 = true :=
  row289.run_of_fast_segment (by decide) terminal289 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part289_0 part289_4) (combine part289_8 part289_12)) (combine (combine part289_16 part289_20) (combine part289_24 part289_28))) (combine (combine (combine part289_32 part289_36) (combine part289_40 part289_44)) (combine (combine part289_48 part289_52) (combine part289_56 part289_60))))

end Levine.RankThreeLowCharts
