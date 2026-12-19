import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data11
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal183 (_ : Nat) (s : List Nat) := index183.lookupStars (RankThreeLowData.stars 183) s

theorem tags183 : row183.agrees = true := by kernel_check_true

private theorem part183_0 : Segment (row183.fastSlot terminal183) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part183_4 : Segment (row183.fastSlot terminal183) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part183_8 : Segment (row183.fastSlot terminal183) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part183_12 : Segment (row183.fastSlot terminal183) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part183_16 : Segment (row183.fastSlot terminal183) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part183_20 : Segment (row183.fastSlot terminal183) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part183_24 : Segment (row183.fastSlot terminal183) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part183_28 : Segment (row183.fastSlot terminal183) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part183_32 : Segment (row183.fastSlot terminal183) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part183_36 : Segment (row183.fastSlot terminal183) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part183_40 : Segment (row183.fastSlot terminal183) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part183_44 : Segment (row183.fastSlot terminal183) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part183_48 : Segment (row183.fastSlot terminal183) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part183_52 : Segment (row183.fastSlot terminal183) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part183_56 : Segment (row183.fastSlot terminal183) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part183_60 : Segment (row183.fastSlot terminal183) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay183 : row183.run terminal183 = true :=
  row183.run_of_fast_segment (by decide) terminal183 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part183_0 part183_4) (combine part183_8 part183_12)) (combine (combine part183_16 part183_20) (combine part183_24 part183_28))) (combine (combine (combine part183_32 part183_36) (combine part183_40 part183_44)) (combine (combine part183_48 part183_52) (combine part183_56 part183_60))))

end Levine.RankThreeLowCharts
