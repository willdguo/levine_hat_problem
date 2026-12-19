import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data41

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal828 (_ : Nat) (_ : List Nat) := false

theorem tags828 : row828.agrees = true := by kernel_check_true

private theorem part828_0 : Segment (row828.fastSlot terminal828) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part828_4 : Segment (row828.fastSlot terminal828) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part828_8 : Segment (row828.fastSlot terminal828) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part828_12 : Segment (row828.fastSlot terminal828) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part828_16 : Segment (row828.fastSlot terminal828) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part828_20 : Segment (row828.fastSlot terminal828) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part828_24 : Segment (row828.fastSlot terminal828) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part828_28 : Segment (row828.fastSlot terminal828) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part828_32 : Segment (row828.fastSlot terminal828) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part828_36 : Segment (row828.fastSlot terminal828) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part828_40 : Segment (row828.fastSlot terminal828) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part828_44 : Segment (row828.fastSlot terminal828) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part828_48 : Segment (row828.fastSlot terminal828) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part828_52 : Segment (row828.fastSlot terminal828) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part828_56 : Segment (row828.fastSlot terminal828) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part828_60 : Segment (row828.fastSlot terminal828) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay828 : row828.run terminal828 = true :=
  row828.run_of_fast_segment (by decide) terminal828 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part828_0 part828_4) (combine part828_8 part828_12)) (combine (combine part828_16 part828_20) (combine part828_24 part828_28))) (combine (combine (combine part828_32 part828_36) (combine part828_40 part828_44)) (combine (combine part828_48 part828_52) (combine part828_56 part828_60))))

end Levine.RankThreeLowCharts
