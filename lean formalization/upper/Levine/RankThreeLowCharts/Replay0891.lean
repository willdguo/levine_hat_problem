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

def terminal891 (_ : Nat) (s : List Nat) := index891.lookupStars (RankThreeLowData.stars 891) s

theorem tags891 : row891.agrees = true := by kernel_check_true

private theorem part891_0 : Segment (row891.fastSlot terminal891) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part891_4 : Segment (row891.fastSlot terminal891) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part891_8 : Segment (row891.fastSlot terminal891) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part891_12 : Segment (row891.fastSlot terminal891) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part891_16 : Segment (row891.fastSlot terminal891) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part891_20 : Segment (row891.fastSlot terminal891) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part891_24 : Segment (row891.fastSlot terminal891) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part891_28 : Segment (row891.fastSlot terminal891) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part891_32 : Segment (row891.fastSlot terminal891) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part891_36 : Segment (row891.fastSlot terminal891) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part891_40 : Segment (row891.fastSlot terminal891) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part891_44 : Segment (row891.fastSlot terminal891) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part891_48 : Segment (row891.fastSlot terminal891) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part891_52 : Segment (row891.fastSlot terminal891) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part891_56 : Segment (row891.fastSlot terminal891) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part891_60 : Segment (row891.fastSlot terminal891) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay891 : row891.run terminal891 = true :=
  row891.run_of_fast_segment (by decide) terminal891 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part891_0 part891_4) (combine part891_8 part891_12)) (combine (combine part891_16 part891_20) (combine part891_24 part891_28))) (combine (combine (combine part891_32 part891_36) (combine part891_40 part891_44)) (combine (combine part891_48 part891_52) (combine part891_56 part891_60))))

end Levine.RankThreeLowCharts
