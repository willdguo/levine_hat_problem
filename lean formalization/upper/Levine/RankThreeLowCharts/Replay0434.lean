import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data25
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal434 (_ : Nat) (s : List Nat) := index434.lookupStars (RankThreeLowData.stars 434) s

theorem tags434 : row434.agrees = true := by kernel_check_true

private theorem part434_0 : Segment (row434.fastSlot terminal434) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part434_4 : Segment (row434.fastSlot terminal434) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part434_8 : Segment (row434.fastSlot terminal434) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part434_12 : Segment (row434.fastSlot terminal434) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part434_16 : Segment (row434.fastSlot terminal434) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part434_20 : Segment (row434.fastSlot terminal434) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part434_24 : Segment (row434.fastSlot terminal434) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part434_28 : Segment (row434.fastSlot terminal434) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part434_32 : Segment (row434.fastSlot terminal434) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part434_36 : Segment (row434.fastSlot terminal434) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part434_40 : Segment (row434.fastSlot terminal434) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part434_44 : Segment (row434.fastSlot terminal434) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part434_48 : Segment (row434.fastSlot terminal434) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part434_52 : Segment (row434.fastSlot terminal434) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part434_56 : Segment (row434.fastSlot terminal434) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part434_60 : Segment (row434.fastSlot terminal434) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay434 : row434.run terminal434 = true :=
  row434.run_of_fast_segment (by decide) terminal434 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part434_0 part434_4) (combine part434_8 part434_12)) (combine (combine part434_16 part434_20) (combine part434_24 part434_28))) (combine (combine (combine part434_32 part434_36) (combine part434_40 part434_44)) (combine (combine part434_48 part434_52) (combine part434_56 part434_60))))

end Levine.RankThreeLowCharts
