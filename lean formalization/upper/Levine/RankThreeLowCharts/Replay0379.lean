import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data22
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal379 (_ : Nat) (s : List Nat) := index379.lookupStars (RankThreeLowData.stars 379) s

theorem tags379 : row379.agrees = true := by kernel_check_true

private theorem part379_0 : Segment (row379.fastSlot terminal379) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part379_4 : Segment (row379.fastSlot terminal379) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part379_8 : Segment (row379.fastSlot terminal379) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part379_12 : Segment (row379.fastSlot terminal379) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part379_16 : Segment (row379.fastSlot terminal379) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part379_20 : Segment (row379.fastSlot terminal379) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part379_24 : Segment (row379.fastSlot terminal379) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part379_28 : Segment (row379.fastSlot terminal379) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part379_32 : Segment (row379.fastSlot terminal379) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part379_36 : Segment (row379.fastSlot terminal379) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part379_40 : Segment (row379.fastSlot terminal379) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part379_44 : Segment (row379.fastSlot terminal379) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part379_48 : Segment (row379.fastSlot terminal379) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part379_52 : Segment (row379.fastSlot terminal379) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part379_56 : Segment (row379.fastSlot terminal379) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part379_60 : Segment (row379.fastSlot terminal379) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay379 : row379.run terminal379 = true :=
  row379.run_of_fast_segment (by decide) terminal379 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part379_0 part379_4) (combine part379_8 part379_12)) (combine (combine part379_16 part379_20) (combine part379_24 part379_28))) (combine (combine (combine part379_32 part379_36) (combine part379_40 part379_44)) (combine (combine part379_48 part379_52) (combine part379_56 part379_60))))

end Levine.RankThreeLowCharts
