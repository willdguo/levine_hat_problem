import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data38
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal706 (_ : Nat) (s : List Nat) := index706.lookupStars (RankThreeLowData.stars 706) s

theorem tags706 : row706.agrees = true := by kernel_check_true

private theorem part706_0 : Segment (row706.fastSlot terminal706) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part706_4 : Segment (row706.fastSlot terminal706) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part706_8 : Segment (row706.fastSlot terminal706) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part706_12 : Segment (row706.fastSlot terminal706) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part706_16 : Segment (row706.fastSlot terminal706) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part706_20 : Segment (row706.fastSlot terminal706) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part706_24 : Segment (row706.fastSlot terminal706) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part706_28 : Segment (row706.fastSlot terminal706) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part706_32 : Segment (row706.fastSlot terminal706) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part706_36 : Segment (row706.fastSlot terminal706) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part706_40 : Segment (row706.fastSlot terminal706) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part706_44 : Segment (row706.fastSlot terminal706) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part706_48 : Segment (row706.fastSlot terminal706) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part706_52 : Segment (row706.fastSlot terminal706) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part706_56 : Segment (row706.fastSlot terminal706) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part706_60 : Segment (row706.fastSlot terminal706) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay706 : row706.run terminal706 = true :=
  row706.run_of_fast_segment (by decide) terminal706 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part706_0 part706_4) (combine part706_8 part706_12)) (combine (combine part706_16 part706_20) (combine part706_24 part706_28))) (combine (combine (combine part706_32 part706_36) (combine part706_40 part706_44)) (combine (combine part706_48 part706_52) (combine part706_56 part706_60))))

end Levine.RankThreeLowCharts
