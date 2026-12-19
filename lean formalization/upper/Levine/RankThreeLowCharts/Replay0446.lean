import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data26

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal446 (_ : Nat) (_ : List Nat) := false

theorem tags446 : row446.agrees = true := by kernel_check_true

private theorem part446_0 : Segment (row446.fastSlot terminal446) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part446_4 : Segment (row446.fastSlot terminal446) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part446_8 : Segment (row446.fastSlot terminal446) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part446_12 : Segment (row446.fastSlot terminal446) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part446_16 : Segment (row446.fastSlot terminal446) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part446_20 : Segment (row446.fastSlot terminal446) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part446_24 : Segment (row446.fastSlot terminal446) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part446_28 : Segment (row446.fastSlot terminal446) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part446_32 : Segment (row446.fastSlot terminal446) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part446_36 : Segment (row446.fastSlot terminal446) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part446_40 : Segment (row446.fastSlot terminal446) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part446_44 : Segment (row446.fastSlot terminal446) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part446_48 : Segment (row446.fastSlot terminal446) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part446_52 : Segment (row446.fastSlot terminal446) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part446_56 : Segment (row446.fastSlot terminal446) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part446_60 : Segment (row446.fastSlot terminal446) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay446 : row446.run terminal446 = true :=
  row446.run_of_fast_segment (by decide) terminal446 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part446_0 part446_4) (combine part446_8 part446_12)) (combine (combine part446_16 part446_20) (combine part446_24 part446_28))) (combine (combine (combine part446_32 part446_36) (combine part446_40 part446_44)) (combine (combine part446_48 part446_52) (combine part446_56 part446_60))))

end Levine.RankThreeLowCharts
