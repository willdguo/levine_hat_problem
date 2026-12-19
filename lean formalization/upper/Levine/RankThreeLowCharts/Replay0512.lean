import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data30
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal512 (_ : Nat) (s : List Nat) := index512.lookupStars (RankThreeLowData.stars 512) s

theorem tags512 : row512.agrees = true := by kernel_check_true

private theorem part512_0 : Segment (row512.fastSlot terminal512) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part512_4 : Segment (row512.fastSlot terminal512) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part512_8 : Segment (row512.fastSlot terminal512) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part512_12 : Segment (row512.fastSlot terminal512) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part512_16 : Segment (row512.fastSlot terminal512) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part512_20 : Segment (row512.fastSlot terminal512) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part512_24 : Segment (row512.fastSlot terminal512) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part512_28 : Segment (row512.fastSlot terminal512) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part512_32 : Segment (row512.fastSlot terminal512) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part512_36 : Segment (row512.fastSlot terminal512) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part512_40 : Segment (row512.fastSlot terminal512) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part512_44 : Segment (row512.fastSlot terminal512) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part512_48 : Segment (row512.fastSlot terminal512) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part512_52 : Segment (row512.fastSlot terminal512) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part512_56 : Segment (row512.fastSlot terminal512) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part512_60 : Segment (row512.fastSlot terminal512) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay512 : row512.run terminal512 = true :=
  row512.run_of_fast_segment (by decide) terminal512 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part512_0 part512_4) (combine part512_8 part512_12)) (combine (combine part512_16 part512_20) (combine part512_24 part512_28))) (combine (combine (combine part512_32 part512_36) (combine part512_40 part512_44)) (combine (combine part512_48 part512_52) (combine part512_56 part512_60))))

end Levine.RankThreeLowCharts
