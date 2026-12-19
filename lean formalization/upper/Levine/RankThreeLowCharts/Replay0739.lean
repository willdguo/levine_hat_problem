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

def terminal739 (_ : Nat) (s : List Nat) := index739.lookupStars (RankThreeLowData.stars 739) s

theorem tags739 : row739.agrees = true := by kernel_check_true

private theorem part739_0 : Segment (row739.fastSlot terminal739) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part739_4 : Segment (row739.fastSlot terminal739) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part739_8 : Segment (row739.fastSlot terminal739) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part739_12 : Segment (row739.fastSlot terminal739) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part739_16 : Segment (row739.fastSlot terminal739) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part739_20 : Segment (row739.fastSlot terminal739) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part739_24 : Segment (row739.fastSlot terminal739) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part739_28 : Segment (row739.fastSlot terminal739) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part739_32 : Segment (row739.fastSlot terminal739) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part739_36 : Segment (row739.fastSlot terminal739) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part739_40 : Segment (row739.fastSlot terminal739) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part739_44 : Segment (row739.fastSlot terminal739) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part739_48 : Segment (row739.fastSlot terminal739) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part739_52 : Segment (row739.fastSlot terminal739) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part739_56 : Segment (row739.fastSlot terminal739) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part739_60 : Segment (row739.fastSlot terminal739) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay739 : row739.run terminal739 = true :=
  row739.run_of_fast_segment (by decide) terminal739 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part739_0 part739_4) (combine part739_8 part739_12)) (combine (combine part739_16 part739_20) (combine part739_24 part739_28))) (combine (combine (combine part739_32 part739_36) (combine part739_40 part739_44)) (combine (combine part739_48 part739_52) (combine part739_56 part739_60))))

end Levine.RankThreeLowCharts
