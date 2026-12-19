import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data42
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal894 (_ : Nat) (s : List Nat) := index894.lookupStars (RankThreeLowData.stars 894) s

theorem tags894 : row894.agrees = true := by kernel_check_true

private theorem part894_0 : Segment (row894.fastSlot terminal894) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part894_4 : Segment (row894.fastSlot terminal894) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part894_8 : Segment (row894.fastSlot terminal894) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part894_12 : Segment (row894.fastSlot terminal894) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part894_16 : Segment (row894.fastSlot terminal894) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part894_20 : Segment (row894.fastSlot terminal894) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part894_24 : Segment (row894.fastSlot terminal894) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part894_28 : Segment (row894.fastSlot terminal894) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part894_32 : Segment (row894.fastSlot terminal894) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part894_36 : Segment (row894.fastSlot terminal894) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part894_40 : Segment (row894.fastSlot terminal894) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part894_44 : Segment (row894.fastSlot terminal894) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part894_48 : Segment (row894.fastSlot terminal894) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part894_52 : Segment (row894.fastSlot terminal894) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part894_56 : Segment (row894.fastSlot terminal894) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part894_60 : Segment (row894.fastSlot terminal894) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay894 : row894.run terminal894 = true :=
  row894.run_of_fast_segment (by decide) terminal894 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part894_0 part894_4) (combine part894_8 part894_12)) (combine (combine part894_16 part894_20) (combine part894_24 part894_28))) (combine (combine (combine part894_32 part894_36) (combine part894_40 part894_44)) (combine (combine part894_48 part894_52) (combine part894_56 part894_60))))

end Levine.RankThreeLowCharts
