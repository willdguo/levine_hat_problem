import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data43
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal973 (_ : Nat) (s : List Nat) := index973.lookupStars (RankThreeLowData.stars 973) s

theorem tags973 : row973.agrees = true := by kernel_check_true

private theorem part973_0 : Segment (row973.fastSlot terminal973) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part973_4 : Segment (row973.fastSlot terminal973) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part973_8 : Segment (row973.fastSlot terminal973) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part973_12 : Segment (row973.fastSlot terminal973) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part973_16 : Segment (row973.fastSlot terminal973) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part973_20 : Segment (row973.fastSlot terminal973) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part973_24 : Segment (row973.fastSlot terminal973) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part973_28 : Segment (row973.fastSlot terminal973) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part973_32 : Segment (row973.fastSlot terminal973) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part973_36 : Segment (row973.fastSlot terminal973) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part973_40 : Segment (row973.fastSlot terminal973) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part973_44 : Segment (row973.fastSlot terminal973) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part973_48 : Segment (row973.fastSlot terminal973) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part973_52 : Segment (row973.fastSlot terminal973) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part973_56 : Segment (row973.fastSlot terminal973) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part973_60 : Segment (row973.fastSlot terminal973) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay973 : row973.run terminal973 = true :=
  row973.run_of_fast_segment (by decide) terminal973 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part973_0 part973_4) (combine part973_8 part973_12)) (combine (combine part973_16 part973_20) (combine part973_24 part973_28))) (combine (combine (combine part973_32 part973_36) (combine part973_40 part973_44)) (combine (combine part973_48 part973_52) (combine part973_56 part973_60))))

end Levine.RankThreeLowCharts
