import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data37
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal649 (_ : Nat) (s : List Nat) := index649.lookupStars (RankThreeLowData.stars 649) s

theorem tags649 : row649.agrees = true := by kernel_check_true

private theorem part649_0 : Segment (row649.fastSlot terminal649) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part649_4 : Segment (row649.fastSlot terminal649) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part649_8 : Segment (row649.fastSlot terminal649) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part649_12 : Segment (row649.fastSlot terminal649) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part649_16 : Segment (row649.fastSlot terminal649) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part649_20 : Segment (row649.fastSlot terminal649) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part649_24 : Segment (row649.fastSlot terminal649) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part649_28 : Segment (row649.fastSlot terminal649) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part649_32 : Segment (row649.fastSlot terminal649) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part649_36 : Segment (row649.fastSlot terminal649) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part649_40 : Segment (row649.fastSlot terminal649) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part649_44 : Segment (row649.fastSlot terminal649) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part649_48 : Segment (row649.fastSlot terminal649) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part649_52 : Segment (row649.fastSlot terminal649) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part649_56 : Segment (row649.fastSlot terminal649) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part649_60 : Segment (row649.fastSlot terminal649) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay649 : row649.run terminal649 = true :=
  row649.run_of_fast_segment (by decide) terminal649 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part649_0 part649_4) (combine part649_8 part649_12)) (combine (combine part649_16 part649_20) (combine part649_24 part649_28))) (combine (combine (combine part649_32 part649_36) (combine part649_40 part649_44)) (combine (combine part649_48 part649_52) (combine part649_56 part649_60))))

end Levine.RankThreeLowCharts
