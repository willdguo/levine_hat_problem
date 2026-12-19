import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data39
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal786 (_ : Nat) (s : List Nat) := index786.lookupStars (RankThreeLowData.stars 786) s

theorem tags786 : row786.agrees = true := by kernel_check_true

private theorem part786_0 : Segment (row786.fastSlot terminal786) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part786_4 : Segment (row786.fastSlot terminal786) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part786_8 : Segment (row786.fastSlot terminal786) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part786_12 : Segment (row786.fastSlot terminal786) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part786_16 : Segment (row786.fastSlot terminal786) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part786_20 : Segment (row786.fastSlot terminal786) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part786_24 : Segment (row786.fastSlot terminal786) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part786_28 : Segment (row786.fastSlot terminal786) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part786_32 : Segment (row786.fastSlot terminal786) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part786_36 : Segment (row786.fastSlot terminal786) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part786_40 : Segment (row786.fastSlot terminal786) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part786_44 : Segment (row786.fastSlot terminal786) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part786_48 : Segment (row786.fastSlot terminal786) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part786_52 : Segment (row786.fastSlot terminal786) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part786_56 : Segment (row786.fastSlot terminal786) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part786_60 : Segment (row786.fastSlot terminal786) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay786 : row786.run terminal786 = true :=
  row786.run_of_fast_segment (by decide) terminal786 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part786_0 part786_4) (combine part786_8 part786_12)) (combine (combine part786_16 part786_20) (combine part786_24 part786_28))) (combine (combine (combine part786_32 part786_36) (combine part786_40 part786_44)) (combine (combine part786_48 part786_52) (combine part786_56 part786_60))))

end Levine.RankThreeLowCharts
