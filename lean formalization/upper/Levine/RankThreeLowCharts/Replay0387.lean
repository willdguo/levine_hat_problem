import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data23

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal387 (_ : Nat) (_ : List Nat) := false

theorem tags387 : row387.agrees = true := by kernel_check_true

private theorem part387_0 : Segment (row387.fastSlot terminal387) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part387_4 : Segment (row387.fastSlot terminal387) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part387_8 : Segment (row387.fastSlot terminal387) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part387_12 : Segment (row387.fastSlot terminal387) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part387_16 : Segment (row387.fastSlot terminal387) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part387_20 : Segment (row387.fastSlot terminal387) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part387_24 : Segment (row387.fastSlot terminal387) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part387_28 : Segment (row387.fastSlot terminal387) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part387_32 : Segment (row387.fastSlot terminal387) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part387_36 : Segment (row387.fastSlot terminal387) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part387_40 : Segment (row387.fastSlot terminal387) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part387_44 : Segment (row387.fastSlot terminal387) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part387_48 : Segment (row387.fastSlot terminal387) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part387_52 : Segment (row387.fastSlot terminal387) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part387_56 : Segment (row387.fastSlot terminal387) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part387_60 : Segment (row387.fastSlot terminal387) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay387 : row387.run terminal387 = true :=
  row387.run_of_fast_segment (by decide) terminal387 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part387_0 part387_4) (combine part387_8 part387_12)) (combine (combine part387_16 part387_20) (combine part387_24 part387_28))) (combine (combine (combine part387_32 part387_36) (combine part387_40 part387_44)) (combine (combine part387_48 part387_52) (combine part387_56 part387_60))))

end Levine.RankThreeLowCharts
