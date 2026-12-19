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

def terminal170 (_ : Nat) (s : List Nat) := index170.lookupStars (RankThreeLowData.stars 170) s

theorem tags170 : row170.agrees = true := by kernel_check_true

private theorem part170_0 : Segment (row170.fastSlot terminal170) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part170_4 : Segment (row170.fastSlot terminal170) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part170_8 : Segment (row170.fastSlot terminal170) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part170_12 : Segment (row170.fastSlot terminal170) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part170_16 : Segment (row170.fastSlot terminal170) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part170_20 : Segment (row170.fastSlot terminal170) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part170_24 : Segment (row170.fastSlot terminal170) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part170_28 : Segment (row170.fastSlot terminal170) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part170_32 : Segment (row170.fastSlot terminal170) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part170_36 : Segment (row170.fastSlot terminal170) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part170_40 : Segment (row170.fastSlot terminal170) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part170_44 : Segment (row170.fastSlot terminal170) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part170_48 : Segment (row170.fastSlot terminal170) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part170_52 : Segment (row170.fastSlot terminal170) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part170_56 : Segment (row170.fastSlot terminal170) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part170_60 : Segment (row170.fastSlot terminal170) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay170 : row170.run terminal170 = true :=
  row170.run_of_fast_segment (by decide) terminal170 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part170_0 part170_4) (combine part170_8 part170_12)) (combine (combine part170_16 part170_20) (combine part170_24 part170_28))) (combine (combine (combine part170_32 part170_36) (combine part170_40 part170_44)) (combine (combine part170_48 part170_52) (combine part170_56 part170_60))))

end Levine.RankThreeLowCharts
