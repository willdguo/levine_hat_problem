import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data00
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal4 (_ : Nat) (s : List Nat) := index4.lookupStars (RankThreeLowData.stars 4) s

theorem tags4 : row4.agrees = true := by kernel_check_true

private theorem part4_0 : Segment (row4.fastSlot terminal4) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part4_4 : Segment (row4.fastSlot terminal4) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part4_8 : Segment (row4.fastSlot terminal4) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part4_12 : Segment (row4.fastSlot terminal4) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part4_16 : Segment (row4.fastSlot terminal4) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part4_20 : Segment (row4.fastSlot terminal4) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part4_24 : Segment (row4.fastSlot terminal4) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part4_28 : Segment (row4.fastSlot terminal4) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part4_32 : Segment (row4.fastSlot terminal4) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part4_36 : Segment (row4.fastSlot terminal4) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part4_40 : Segment (row4.fastSlot terminal4) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part4_44 : Segment (row4.fastSlot terminal4) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part4_48 : Segment (row4.fastSlot terminal4) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part4_52 : Segment (row4.fastSlot terminal4) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part4_56 : Segment (row4.fastSlot terminal4) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part4_60 : Segment (row4.fastSlot terminal4) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay4 : row4.run terminal4 = true :=
  row4.run_of_fast_segment (by decide) terminal4 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part4_0 part4_4) (combine part4_8 part4_12)) (combine (combine part4_16 part4_20) (combine part4_24 part4_28))) (combine (combine (combine part4_32 part4_36) (combine part4_40 part4_44)) (combine (combine part4_48 part4_52) (combine part4_56 part4_60))))

end Levine.RankThreeLowCharts
