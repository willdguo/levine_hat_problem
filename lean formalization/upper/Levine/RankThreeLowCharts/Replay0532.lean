import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data31

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal532 (_ : Nat) (_ : List Nat) := false

theorem tags532 : row532.agrees = true := by kernel_check_true

private theorem part532_0 : Segment (row532.fastSlot terminal532) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part532_4 : Segment (row532.fastSlot terminal532) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part532_8 : Segment (row532.fastSlot terminal532) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part532_12 : Segment (row532.fastSlot terminal532) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part532_16 : Segment (row532.fastSlot terminal532) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part532_20 : Segment (row532.fastSlot terminal532) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part532_24 : Segment (row532.fastSlot terminal532) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part532_28 : Segment (row532.fastSlot terminal532) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part532_32 : Segment (row532.fastSlot terminal532) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part532_36 : Segment (row532.fastSlot terminal532) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part532_40 : Segment (row532.fastSlot terminal532) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part532_44 : Segment (row532.fastSlot terminal532) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part532_48 : Segment (row532.fastSlot terminal532) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part532_52 : Segment (row532.fastSlot terminal532) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part532_56 : Segment (row532.fastSlot terminal532) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part532_60 : Segment (row532.fastSlot terminal532) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay532 : row532.run terminal532 = true :=
  row532.run_of_fast_segment (by decide) terminal532 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part532_0 part532_4) (combine part532_8 part532_12)) (combine (combine part532_16 part532_20) (combine part532_24 part532_28))) (combine (combine (combine part532_32 part532_36) (combine part532_40 part532_44)) (combine (combine part532_48 part532_52) (combine part532_56 part532_60))))

end Levine.RankThreeLowCharts
