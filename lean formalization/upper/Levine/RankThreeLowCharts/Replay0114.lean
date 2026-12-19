import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data08
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal114 (_ : Nat) (s : List Nat) := index114.lookupStars (RankThreeLowData.stars 114) s

theorem tags114 : row114.agrees = true := by kernel_check_true

private theorem part114_0 : Segment (row114.fastSlot terminal114) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part114_4 : Segment (row114.fastSlot terminal114) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part114_8 : Segment (row114.fastSlot terminal114) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part114_12 : Segment (row114.fastSlot terminal114) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part114_16 : Segment (row114.fastSlot terminal114) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part114_20 : Segment (row114.fastSlot terminal114) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part114_24 : Segment (row114.fastSlot terminal114) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part114_28 : Segment (row114.fastSlot terminal114) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part114_32 : Segment (row114.fastSlot terminal114) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part114_36 : Segment (row114.fastSlot terminal114) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part114_40 : Segment (row114.fastSlot terminal114) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part114_44 : Segment (row114.fastSlot terminal114) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part114_48 : Segment (row114.fastSlot terminal114) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part114_52 : Segment (row114.fastSlot terminal114) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part114_56 : Segment (row114.fastSlot terminal114) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part114_60 : Segment (row114.fastSlot terminal114) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay114 : row114.run terminal114 = true :=
  row114.run_of_fast_segment (by decide) terminal114 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part114_0 part114_4) (combine part114_8 part114_12)) (combine (combine part114_16 part114_20) (combine part114_24 part114_28))) (combine (combine (combine part114_32 part114_36) (combine part114_40 part114_44)) (combine (combine part114_48 part114_52) (combine part114_56 part114_60))))

end Levine.RankThreeLowCharts
