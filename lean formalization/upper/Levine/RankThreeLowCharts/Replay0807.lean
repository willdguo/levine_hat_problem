import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data40
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal807 (_ : Nat) (s : List Nat) := index807.lookupStars (RankThreeLowData.stars 807) s

theorem tags807 : row807.agrees = true := by kernel_check_true

private theorem part807_0 : Segment (row807.fastSlot terminal807) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part807_4 : Segment (row807.fastSlot terminal807) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part807_8 : Segment (row807.fastSlot terminal807) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part807_12 : Segment (row807.fastSlot terminal807) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part807_16 : Segment (row807.fastSlot terminal807) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part807_20 : Segment (row807.fastSlot terminal807) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part807_24 : Segment (row807.fastSlot terminal807) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part807_28 : Segment (row807.fastSlot terminal807) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part807_32 : Segment (row807.fastSlot terminal807) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part807_36 : Segment (row807.fastSlot terminal807) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part807_40 : Segment (row807.fastSlot terminal807) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part807_44 : Segment (row807.fastSlot terminal807) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part807_48 : Segment (row807.fastSlot terminal807) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part807_52 : Segment (row807.fastSlot terminal807) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part807_56 : Segment (row807.fastSlot terminal807) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part807_60 : Segment (row807.fastSlot terminal807) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay807 : row807.run terminal807 = true :=
  row807.run_of_fast_segment (by decide) terminal807 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part807_0 part807_4) (combine part807_8 part807_12)) (combine (combine part807_16 part807_20) (combine part807_24 part807_28))) (combine (combine (combine part807_32 part807_36) (combine part807_40 part807_44)) (combine (combine part807_48 part807_52) (combine part807_56 part807_60))))

end Levine.RankThreeLowCharts
