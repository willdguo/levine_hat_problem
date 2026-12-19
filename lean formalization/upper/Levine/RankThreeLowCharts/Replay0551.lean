import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data32
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal551 (_ : Nat) (s : List Nat) := index551.lookupStars (RankThreeLowData.stars 551) s

theorem tags551 : row551.agrees = true := by kernel_check_true

private theorem part551_0 : Segment (row551.fastSlot terminal551) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part551_4 : Segment (row551.fastSlot terminal551) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part551_8 : Segment (row551.fastSlot terminal551) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part551_12 : Segment (row551.fastSlot terminal551) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part551_16 : Segment (row551.fastSlot terminal551) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part551_20 : Segment (row551.fastSlot terminal551) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part551_24 : Segment (row551.fastSlot terminal551) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part551_28 : Segment (row551.fastSlot terminal551) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part551_32 : Segment (row551.fastSlot terminal551) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part551_36 : Segment (row551.fastSlot terminal551) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part551_40 : Segment (row551.fastSlot terminal551) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part551_44 : Segment (row551.fastSlot terminal551) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part551_48 : Segment (row551.fastSlot terminal551) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part551_52 : Segment (row551.fastSlot terminal551) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part551_56 : Segment (row551.fastSlot terminal551) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part551_60 : Segment (row551.fastSlot terminal551) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay551 : row551.run terminal551 = true :=
  row551.run_of_fast_segment (by decide) terminal551 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part551_0 part551_4) (combine part551_8 part551_12)) (combine (combine part551_16 part551_20) (combine part551_24 part551_28))) (combine (combine (combine part551_32 part551_36) (combine part551_40 part551_44)) (combine (combine part551_48 part551_52) (combine part551_56 part551_60))))

end Levine.RankThreeLowCharts
