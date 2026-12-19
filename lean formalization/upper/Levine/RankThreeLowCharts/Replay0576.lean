import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data33
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal576 (_ : Nat) (s : List Nat) := index576.lookupStars (RankThreeLowData.stars 576) s

theorem tags576 : row576.agrees = true := by kernel_check_true

private theorem part576_0 : Segment (row576.fastSlot terminal576) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part576_4 : Segment (row576.fastSlot terminal576) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part576_8 : Segment (row576.fastSlot terminal576) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part576_12 : Segment (row576.fastSlot terminal576) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part576_16 : Segment (row576.fastSlot terminal576) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part576_20 : Segment (row576.fastSlot terminal576) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part576_24 : Segment (row576.fastSlot terminal576) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part576_28 : Segment (row576.fastSlot terminal576) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part576_32 : Segment (row576.fastSlot terminal576) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part576_36 : Segment (row576.fastSlot terminal576) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part576_40 : Segment (row576.fastSlot terminal576) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part576_44 : Segment (row576.fastSlot terminal576) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part576_48 : Segment (row576.fastSlot terminal576) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part576_52 : Segment (row576.fastSlot terminal576) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part576_56 : Segment (row576.fastSlot terminal576) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part576_60 : Segment (row576.fastSlot terminal576) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay576 : row576.run terminal576 = true :=
  row576.run_of_fast_segment (by decide) terminal576 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part576_0 part576_4) (combine part576_8 part576_12)) (combine (combine part576_16 part576_20) (combine part576_24 part576_28))) (combine (combine (combine part576_32 part576_36) (combine part576_40 part576_44)) (combine (combine part576_48 part576_52) (combine part576_56 part576_60))))

end Levine.RankThreeLowCharts
