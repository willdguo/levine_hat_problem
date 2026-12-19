import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data09
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal137 (_ : Nat) (s : List Nat) := index137.lookupStars (RankThreeLowData.stars 137) s

theorem tags137 : row137.agrees = true := by kernel_check_true

private theorem part137_0 : Segment (row137.fastSlot terminal137) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part137_4 : Segment (row137.fastSlot terminal137) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part137_8 : Segment (row137.fastSlot terminal137) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part137_12 : Segment (row137.fastSlot terminal137) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part137_16 : Segment (row137.fastSlot terminal137) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part137_20 : Segment (row137.fastSlot terminal137) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part137_24 : Segment (row137.fastSlot terminal137) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part137_28 : Segment (row137.fastSlot terminal137) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part137_32 : Segment (row137.fastSlot terminal137) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part137_36 : Segment (row137.fastSlot terminal137) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part137_40 : Segment (row137.fastSlot terminal137) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part137_44 : Segment (row137.fastSlot terminal137) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part137_48 : Segment (row137.fastSlot terminal137) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part137_52 : Segment (row137.fastSlot terminal137) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part137_56 : Segment (row137.fastSlot terminal137) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part137_60 : Segment (row137.fastSlot terminal137) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay137 : row137.run terminal137 = true :=
  row137.run_of_fast_segment (by decide) terminal137 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part137_0 part137_4) (combine part137_8 part137_12)) (combine (combine part137_16 part137_20) (combine part137_24 part137_28))) (combine (combine (combine part137_32 part137_36) (combine part137_40 part137_44)) (combine (combine part137_48 part137_52) (combine part137_56 part137_60))))

end Levine.RankThreeLowCharts
