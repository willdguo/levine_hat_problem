import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data12
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal190 (_ : Nat) (s : List Nat) := index190.lookupStars (RankThreeLowData.stars 190) s

theorem tags190 : row190.agrees = true := by kernel_check_true

private theorem part190_0 : Segment (row190.fastSlot terminal190) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part190_4 : Segment (row190.fastSlot terminal190) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part190_8 : Segment (row190.fastSlot terminal190) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part190_12 : Segment (row190.fastSlot terminal190) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part190_16 : Segment (row190.fastSlot terminal190) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part190_20 : Segment (row190.fastSlot terminal190) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part190_24 : Segment (row190.fastSlot terminal190) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part190_28 : Segment (row190.fastSlot terminal190) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part190_32 : Segment (row190.fastSlot terminal190) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part190_36 : Segment (row190.fastSlot terminal190) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part190_40 : Segment (row190.fastSlot terminal190) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part190_44 : Segment (row190.fastSlot terminal190) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part190_48 : Segment (row190.fastSlot terminal190) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part190_52 : Segment (row190.fastSlot terminal190) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part190_56 : Segment (row190.fastSlot terminal190) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part190_60 : Segment (row190.fastSlot terminal190) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay190 : row190.run terminal190 = true :=
  row190.run_of_fast_segment (by decide) terminal190 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part190_0 part190_4) (combine part190_8 part190_12)) (combine (combine part190_16 part190_20) (combine part190_24 part190_28))) (combine (combine (combine part190_32 part190_36) (combine part190_40 part190_44)) (combine (combine part190_48 part190_52) (combine part190_56 part190_60))))

end Levine.RankThreeLowCharts
