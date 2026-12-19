import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data16

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal280 (_ : Nat) (_ : List Nat) := false

theorem tags280 : row280.agrees = true := by kernel_check_true

private theorem part280_0 : Segment (row280.fastSlot terminal280) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part280_4 : Segment (row280.fastSlot terminal280) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part280_8 : Segment (row280.fastSlot terminal280) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part280_12 : Segment (row280.fastSlot terminal280) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part280_16 : Segment (row280.fastSlot terminal280) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part280_20 : Segment (row280.fastSlot terminal280) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part280_24 : Segment (row280.fastSlot terminal280) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part280_28 : Segment (row280.fastSlot terminal280) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part280_32 : Segment (row280.fastSlot terminal280) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part280_36 : Segment (row280.fastSlot terminal280) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part280_40 : Segment (row280.fastSlot terminal280) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part280_44 : Segment (row280.fastSlot terminal280) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part280_48 : Segment (row280.fastSlot terminal280) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part280_52 : Segment (row280.fastSlot terminal280) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part280_56 : Segment (row280.fastSlot terminal280) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part280_60 : Segment (row280.fastSlot terminal280) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay280 : row280.run terminal280 = true :=
  row280.run_of_fast_segment (by decide) terminal280 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part280_0 part280_4) (combine part280_8 part280_12)) (combine (combine part280_16 part280_20) (combine part280_24 part280_28))) (combine (combine (combine part280_32 part280_36) (combine part280_40 part280_44)) (combine (combine part280_48 part280_52) (combine part280_56 part280_60))))

end Levine.RankThreeLowCharts
