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

def terminal983 (_ : Nat) (s : List Nat) := index983.lookupStars (RankThreeLowData.stars 983) s

theorem tags983 : row983.agrees = true := by kernel_check_true

private theorem part983_0 : Segment (row983.fastSlot terminal983) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part983_4 : Segment (row983.fastSlot terminal983) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part983_8 : Segment (row983.fastSlot terminal983) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part983_12 : Segment (row983.fastSlot terminal983) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part983_16 : Segment (row983.fastSlot terminal983) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part983_20 : Segment (row983.fastSlot terminal983) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part983_24 : Segment (row983.fastSlot terminal983) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part983_28 : Segment (row983.fastSlot terminal983) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part983_32 : Segment (row983.fastSlot terminal983) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part983_36 : Segment (row983.fastSlot terminal983) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part983_40 : Segment (row983.fastSlot terminal983) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part983_44 : Segment (row983.fastSlot terminal983) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part983_48 : Segment (row983.fastSlot terminal983) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part983_52 : Segment (row983.fastSlot terminal983) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part983_56 : Segment (row983.fastSlot terminal983) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part983_60 : Segment (row983.fastSlot terminal983) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay983 : row983.run terminal983 = true :=
  row983.run_of_fast_segment (by decide) terminal983 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part983_0 part983_4) (combine part983_8 part983_12)) (combine (combine part983_16 part983_20) (combine part983_24 part983_28))) (combine (combine (combine part983_32 part983_36) (combine part983_40 part983_44)) (combine (combine part983_48 part983_52) (combine part983_56 part983_60))))

end Levine.RankThreeLowCharts
