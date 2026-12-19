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

def terminal842 (_ : Nat) (s : List Nat) := index842.lookupStars (RankThreeLowData.stars 842) s

theorem tags842 : row842.agrees = true := by kernel_check_true

private theorem part842_0 : Segment (row842.fastSlot terminal842) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part842_4 : Segment (row842.fastSlot terminal842) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part842_8 : Segment (row842.fastSlot terminal842) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part842_12 : Segment (row842.fastSlot terminal842) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part842_16 : Segment (row842.fastSlot terminal842) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part842_20 : Segment (row842.fastSlot terminal842) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part842_24 : Segment (row842.fastSlot terminal842) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part842_28 : Segment (row842.fastSlot terminal842) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part842_32 : Segment (row842.fastSlot terminal842) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part842_36 : Segment (row842.fastSlot terminal842) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part842_40 : Segment (row842.fastSlot terminal842) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part842_44 : Segment (row842.fastSlot terminal842) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part842_48 : Segment (row842.fastSlot terminal842) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part842_52 : Segment (row842.fastSlot terminal842) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part842_56 : Segment (row842.fastSlot terminal842) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part842_60 : Segment (row842.fastSlot terminal842) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay842 : row842.run terminal842 = true :=
  row842.run_of_fast_segment (by decide) terminal842 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part842_0 part842_4) (combine part842_8 part842_12)) (combine (combine part842_16 part842_20) (combine part842_24 part842_28))) (combine (combine (combine part842_32 part842_36) (combine part842_40 part842_44)) (combine (combine part842_48 part842_52) (combine part842_56 part842_60))))

end Levine.RankThreeLowCharts
