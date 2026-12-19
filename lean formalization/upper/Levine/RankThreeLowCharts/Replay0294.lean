import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data17

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal294 (_ : Nat) (_ : List Nat) := false

theorem tags294 : row294.agrees = true := by kernel_check_true

private theorem part294_0 : Segment (row294.fastSlot terminal294) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part294_4 : Segment (row294.fastSlot terminal294) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part294_8 : Segment (row294.fastSlot terminal294) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part294_12 : Segment (row294.fastSlot terminal294) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part294_16 : Segment (row294.fastSlot terminal294) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part294_20 : Segment (row294.fastSlot terminal294) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part294_24 : Segment (row294.fastSlot terminal294) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part294_28 : Segment (row294.fastSlot terminal294) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part294_32 : Segment (row294.fastSlot terminal294) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part294_36 : Segment (row294.fastSlot terminal294) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part294_40 : Segment (row294.fastSlot terminal294) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part294_44 : Segment (row294.fastSlot terminal294) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part294_48 : Segment (row294.fastSlot terminal294) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part294_52 : Segment (row294.fastSlot terminal294) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part294_56 : Segment (row294.fastSlot terminal294) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part294_60 : Segment (row294.fastSlot terminal294) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay294 : row294.run terminal294 = true :=
  row294.run_of_fast_segment (by decide) terminal294 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part294_0 part294_4) (combine part294_8 part294_12)) (combine (combine part294_16 part294_20) (combine part294_24 part294_28))) (combine (combine (combine part294_32 part294_36) (combine part294_40 part294_44)) (combine (combine part294_48 part294_52) (combine part294_56 part294_60))))

end Levine.RankThreeLowCharts
