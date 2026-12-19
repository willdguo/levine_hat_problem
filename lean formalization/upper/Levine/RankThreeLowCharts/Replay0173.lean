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

def terminal173 (_ : Nat) (s : List Nat) := index173.lookupStars (RankThreeLowData.stars 173) s

theorem tags173 : row173.agrees = true := by kernel_check_true

private theorem part173_0 : Segment (row173.fastSlot terminal173) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part173_4 : Segment (row173.fastSlot terminal173) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part173_8 : Segment (row173.fastSlot terminal173) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part173_12 : Segment (row173.fastSlot terminal173) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part173_16 : Segment (row173.fastSlot terminal173) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part173_20 : Segment (row173.fastSlot terminal173) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part173_24 : Segment (row173.fastSlot terminal173) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part173_28 : Segment (row173.fastSlot terminal173) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part173_32 : Segment (row173.fastSlot terminal173) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part173_36 : Segment (row173.fastSlot terminal173) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part173_40 : Segment (row173.fastSlot terminal173) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part173_44 : Segment (row173.fastSlot terminal173) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part173_48 : Segment (row173.fastSlot terminal173) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part173_52 : Segment (row173.fastSlot terminal173) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part173_56 : Segment (row173.fastSlot terminal173) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part173_60 : Segment (row173.fastSlot terminal173) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay173 : row173.run terminal173 = true :=
  row173.run_of_fast_segment (by decide) terminal173 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part173_0 part173_4) (combine part173_8 part173_12)) (combine (combine part173_16 part173_20) (combine part173_24 part173_28))) (combine (combine (combine part173_32 part173_36) (combine part173_40 part173_44)) (combine (combine part173_48 part173_52) (combine part173_56 part173_60))))

end Levine.RankThreeLowCharts
