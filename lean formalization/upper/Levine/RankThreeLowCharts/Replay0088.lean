import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data06
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal88 (_ : Nat) (s : List Nat) := index88.lookupStars (RankThreeLowData.stars 88) s

theorem tags88 : row88.agrees = true := by kernel_check_true

private theorem part88_0 : Segment (row88.fastSlot terminal88) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part88_4 : Segment (row88.fastSlot terminal88) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part88_8 : Segment (row88.fastSlot terminal88) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part88_12 : Segment (row88.fastSlot terminal88) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part88_16 : Segment (row88.fastSlot terminal88) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part88_20 : Segment (row88.fastSlot terminal88) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part88_24 : Segment (row88.fastSlot terminal88) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part88_28 : Segment (row88.fastSlot terminal88) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part88_32 : Segment (row88.fastSlot terminal88) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part88_36 : Segment (row88.fastSlot terminal88) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part88_40 : Segment (row88.fastSlot terminal88) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part88_44 : Segment (row88.fastSlot terminal88) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part88_48 : Segment (row88.fastSlot terminal88) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part88_52 : Segment (row88.fastSlot terminal88) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part88_56 : Segment (row88.fastSlot terminal88) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part88_60 : Segment (row88.fastSlot terminal88) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay88 : row88.run terminal88 = true :=
  row88.run_of_fast_segment (by decide) terminal88 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part88_0 part88_4) (combine part88_8 part88_12)) (combine (combine part88_16 part88_20) (combine part88_24 part88_28))) (combine (combine (combine part88_32 part88_36) (combine part88_40 part88_44)) (combine (combine part88_48 part88_52) (combine part88_56 part88_60))))

end Levine.RankThreeLowCharts
