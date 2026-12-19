import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data44
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal993 (_ : Nat) (s : List Nat) := index993.lookupStars (RankThreeLowData.stars 993) s

theorem tags993 : row993.agrees = true := by kernel_check_true

private theorem part993_0 : Segment (row993.fastSlot terminal993) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part993_4 : Segment (row993.fastSlot terminal993) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part993_8 : Segment (row993.fastSlot terminal993) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part993_12 : Segment (row993.fastSlot terminal993) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part993_16 : Segment (row993.fastSlot terminal993) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part993_20 : Segment (row993.fastSlot terminal993) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part993_24 : Segment (row993.fastSlot terminal993) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part993_28 : Segment (row993.fastSlot terminal993) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part993_32 : Segment (row993.fastSlot terminal993) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part993_36 : Segment (row993.fastSlot terminal993) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part993_40 : Segment (row993.fastSlot terminal993) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part993_44 : Segment (row993.fastSlot terminal993) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part993_48 : Segment (row993.fastSlot terminal993) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part993_52 : Segment (row993.fastSlot terminal993) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part993_56 : Segment (row993.fastSlot terminal993) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part993_60 : Segment (row993.fastSlot terminal993) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay993 : row993.run terminal993 = true :=
  row993.run_of_fast_segment (by decide) terminal993 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part993_0 part993_4) (combine part993_8 part993_12)) (combine (combine part993_16 part993_20) (combine part993_24 part993_28))) (combine (combine (combine part993_32 part993_36) (combine part993_40 part993_44)) (combine (combine part993_48 part993_52) (combine part993_56 part993_60))))

end Levine.RankThreeLowCharts
