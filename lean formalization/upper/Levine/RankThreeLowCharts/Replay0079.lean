import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data05
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal79 (_ : Nat) (s : List Nat) := index79.lookupStars (RankThreeLowData.stars 79) s

theorem tags79 : row79.agrees = true := by kernel_check_true

private theorem part79_0 : Segment (row79.fastSlot terminal79) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part79_4 : Segment (row79.fastSlot terminal79) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part79_8 : Segment (row79.fastSlot terminal79) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part79_12 : Segment (row79.fastSlot terminal79) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part79_16 : Segment (row79.fastSlot terminal79) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part79_20 : Segment (row79.fastSlot terminal79) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part79_24 : Segment (row79.fastSlot terminal79) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part79_28 : Segment (row79.fastSlot terminal79) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part79_32 : Segment (row79.fastSlot terminal79) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part79_36 : Segment (row79.fastSlot terminal79) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part79_40 : Segment (row79.fastSlot terminal79) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part79_44 : Segment (row79.fastSlot terminal79) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part79_48 : Segment (row79.fastSlot terminal79) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part79_52 : Segment (row79.fastSlot terminal79) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part79_56 : Segment (row79.fastSlot terminal79) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part79_60 : Segment (row79.fastSlot terminal79) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay79 : row79.run terminal79 = true :=
  row79.run_of_fast_segment (by decide) terminal79 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part79_0 part79_4) (combine part79_8 part79_12)) (combine (combine part79_16 part79_20) (combine part79_24 part79_28))) (combine (combine (combine part79_32 part79_36) (combine part79_40 part79_44)) (combine (combine part79_48 part79_52) (combine part79_56 part79_60))))

end Levine.RankThreeLowCharts
