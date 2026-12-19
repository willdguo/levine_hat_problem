import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data14
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal252 (_ : Nat) (s : List Nat) := index252.lookupStars (RankThreeLowData.stars 252) s

theorem tags252 : row252.agrees = true := by kernel_check_true

private theorem part252_0 : Segment (row252.fastSlot terminal252) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part252_4 : Segment (row252.fastSlot terminal252) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part252_8 : Segment (row252.fastSlot terminal252) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part252_12 : Segment (row252.fastSlot terminal252) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part252_16 : Segment (row252.fastSlot terminal252) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part252_20 : Segment (row252.fastSlot terminal252) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part252_24 : Segment (row252.fastSlot terminal252) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part252_28 : Segment (row252.fastSlot terminal252) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part252_32 : Segment (row252.fastSlot terminal252) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part252_36 : Segment (row252.fastSlot terminal252) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part252_40 : Segment (row252.fastSlot terminal252) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part252_44 : Segment (row252.fastSlot terminal252) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part252_48 : Segment (row252.fastSlot terminal252) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part252_52 : Segment (row252.fastSlot terminal252) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part252_56 : Segment (row252.fastSlot terminal252) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part252_60 : Segment (row252.fastSlot terminal252) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay252 : row252.run terminal252 = true :=
  row252.run_of_fast_segment (by decide) terminal252 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part252_0 part252_4) (combine part252_8 part252_12)) (combine (combine part252_16 part252_20) (combine part252_24 part252_28))) (combine (combine (combine part252_32 part252_36) (combine part252_40 part252_44)) (combine (combine part252_48 part252_52) (combine part252_56 part252_60))))

end Levine.RankThreeLowCharts
