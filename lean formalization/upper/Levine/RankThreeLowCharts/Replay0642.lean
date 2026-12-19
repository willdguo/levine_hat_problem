import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data36
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal642 (_ : Nat) (s : List Nat) := index642.lookupStars (RankThreeLowData.stars 642) s

theorem tags642 : row642.agrees = true := by kernel_check_true

private theorem part642_0 : Segment (row642.fastSlot terminal642) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part642_4 : Segment (row642.fastSlot terminal642) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part642_8 : Segment (row642.fastSlot terminal642) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part642_12 : Segment (row642.fastSlot terminal642) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part642_16 : Segment (row642.fastSlot terminal642) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part642_20 : Segment (row642.fastSlot terminal642) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part642_24 : Segment (row642.fastSlot terminal642) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part642_28 : Segment (row642.fastSlot terminal642) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part642_32 : Segment (row642.fastSlot terminal642) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part642_36 : Segment (row642.fastSlot terminal642) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part642_40 : Segment (row642.fastSlot terminal642) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part642_44 : Segment (row642.fastSlot terminal642) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part642_48 : Segment (row642.fastSlot terminal642) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part642_52 : Segment (row642.fastSlot terminal642) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part642_56 : Segment (row642.fastSlot terminal642) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part642_60 : Segment (row642.fastSlot terminal642) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay642 : row642.run terminal642 = true :=
  row642.run_of_fast_segment (by decide) terminal642 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part642_0 part642_4) (combine part642_8 part642_12)) (combine (combine part642_16 part642_20) (combine part642_24 part642_28))) (combine (combine (combine part642_32 part642_36) (combine part642_40 part642_44)) (combine (combine part642_48 part642_52) (combine part642_56 part642_60))))

end Levine.RankThreeLowCharts
