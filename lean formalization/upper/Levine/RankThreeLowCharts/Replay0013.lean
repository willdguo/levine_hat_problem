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

def terminal13 (_ : Nat) (s : List Nat) := index13.lookupStars (RankThreeLowData.stars 13) s

theorem tags13 : row13.agrees = true := by kernel_check_true

private theorem part13_0 : Segment (row13.fastSlot terminal13) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part13_4 : Segment (row13.fastSlot terminal13) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part13_8 : Segment (row13.fastSlot terminal13) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part13_12 : Segment (row13.fastSlot terminal13) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part13_16 : Segment (row13.fastSlot terminal13) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part13_20 : Segment (row13.fastSlot terminal13) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part13_24 : Segment (row13.fastSlot terminal13) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part13_28 : Segment (row13.fastSlot terminal13) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part13_32 : Segment (row13.fastSlot terminal13) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part13_36 : Segment (row13.fastSlot terminal13) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part13_40 : Segment (row13.fastSlot terminal13) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part13_44 : Segment (row13.fastSlot terminal13) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part13_48 : Segment (row13.fastSlot terminal13) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part13_52 : Segment (row13.fastSlot terminal13) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part13_56 : Segment (row13.fastSlot terminal13) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part13_60 : Segment (row13.fastSlot terminal13) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay13 : row13.run terminal13 = true :=
  row13.run_of_fast_segment (by decide) terminal13 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part13_0 part13_4) (combine part13_8 part13_12)) (combine (combine part13_16 part13_20) (combine part13_24 part13_28))) (combine (combine (combine part13_32 part13_36) (combine part13_40 part13_44)) (combine (combine part13_48 part13_52) (combine part13_56 part13_60))))

end Levine.RankThreeLowCharts
