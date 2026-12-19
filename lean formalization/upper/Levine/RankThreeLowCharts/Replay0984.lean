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

def terminal984 (_ : Nat) (s : List Nat) := index984.lookupStars (RankThreeLowData.stars 984) s

theorem tags984 : row984.agrees = true := by kernel_check_true

private theorem part984_0 : Segment (row984.fastSlot terminal984) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part984_4 : Segment (row984.fastSlot terminal984) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part984_8 : Segment (row984.fastSlot terminal984) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part984_12 : Segment (row984.fastSlot terminal984) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part984_16 : Segment (row984.fastSlot terminal984) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part984_20 : Segment (row984.fastSlot terminal984) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part984_24 : Segment (row984.fastSlot terminal984) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part984_28 : Segment (row984.fastSlot terminal984) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part984_32 : Segment (row984.fastSlot terminal984) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part984_36 : Segment (row984.fastSlot terminal984) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part984_40 : Segment (row984.fastSlot terminal984) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part984_44 : Segment (row984.fastSlot terminal984) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part984_48 : Segment (row984.fastSlot terminal984) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part984_52 : Segment (row984.fastSlot terminal984) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part984_56 : Segment (row984.fastSlot terminal984) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part984_60 : Segment (row984.fastSlot terminal984) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay984 : row984.run terminal984 = true :=
  row984.run_of_fast_segment (by decide) terminal984 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part984_0 part984_4) (combine part984_8 part984_12)) (combine (combine part984_16 part984_20) (combine part984_24 part984_28))) (combine (combine (combine part984_32 part984_36) (combine part984_40 part984_44)) (combine (combine part984_48 part984_52) (combine part984_56 part984_60))))

end Levine.RankThreeLowCharts
