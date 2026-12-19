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

def terminal792 (_ : Nat) (s : List Nat) := index792.lookupStars (RankThreeLowData.stars 792) s

theorem tags792 : row792.agrees = true := by kernel_check_true

private theorem part792_0 : Segment (row792.fastSlot terminal792) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part792_4 : Segment (row792.fastSlot terminal792) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part792_8 : Segment (row792.fastSlot terminal792) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part792_12 : Segment (row792.fastSlot terminal792) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part792_16 : Segment (row792.fastSlot terminal792) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part792_20 : Segment (row792.fastSlot terminal792) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part792_24 : Segment (row792.fastSlot terminal792) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part792_28 : Segment (row792.fastSlot terminal792) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part792_32 : Segment (row792.fastSlot terminal792) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part792_36 : Segment (row792.fastSlot terminal792) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part792_40 : Segment (row792.fastSlot terminal792) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part792_44 : Segment (row792.fastSlot terminal792) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part792_48 : Segment (row792.fastSlot terminal792) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part792_52 : Segment (row792.fastSlot terminal792) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part792_56 : Segment (row792.fastSlot terminal792) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part792_60 : Segment (row792.fastSlot terminal792) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay792 : row792.run terminal792 = true :=
  row792.run_of_fast_segment (by decide) terminal792 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part792_0 part792_4) (combine part792_8 part792_12)) (combine (combine part792_16 part792_20) (combine part792_24 part792_28))) (combine (combine (combine part792_32 part792_36) (combine part792_40 part792_44)) (combine (combine part792_48 part792_52) (combine part792_56 part792_60))))

end Levine.RankThreeLowCharts
