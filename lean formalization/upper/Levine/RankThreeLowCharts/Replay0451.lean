import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data27
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal451 (_ : Nat) (s : List Nat) := index451.lookupStars (RankThreeLowData.stars 451) s

theorem tags451 : row451.agrees = true := by kernel_check_true

private theorem part451_0 : Segment (row451.fastSlot terminal451) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part451_4 : Segment (row451.fastSlot terminal451) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part451_8 : Segment (row451.fastSlot terminal451) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part451_12 : Segment (row451.fastSlot terminal451) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part451_16 : Segment (row451.fastSlot terminal451) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part451_20 : Segment (row451.fastSlot terminal451) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part451_24 : Segment (row451.fastSlot terminal451) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part451_28 : Segment (row451.fastSlot terminal451) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part451_32 : Segment (row451.fastSlot terminal451) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part451_36 : Segment (row451.fastSlot terminal451) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part451_40 : Segment (row451.fastSlot terminal451) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part451_44 : Segment (row451.fastSlot terminal451) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part451_48 : Segment (row451.fastSlot terminal451) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part451_52 : Segment (row451.fastSlot terminal451) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part451_56 : Segment (row451.fastSlot terminal451) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part451_60 : Segment (row451.fastSlot terminal451) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay451 : row451.run terminal451 = true :=
  row451.run_of_fast_segment (by decide) terminal451 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part451_0 part451_4) (combine part451_8 part451_12)) (combine (combine part451_16 part451_20) (combine part451_24 part451_28))) (combine (combine (combine part451_32 part451_36) (combine part451_40 part451_44)) (combine (combine part451_48 part451_52) (combine part451_56 part451_60))))

end Levine.RankThreeLowCharts
