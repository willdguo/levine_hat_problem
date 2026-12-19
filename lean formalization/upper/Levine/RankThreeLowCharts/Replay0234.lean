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

def terminal234 (_ : Nat) (s : List Nat) := index234.lookupStars (RankThreeLowData.stars 234) s

theorem tags234 : row234.agrees = true := by kernel_check_true

private theorem part234_0 : Segment (row234.fastSlot terminal234) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part234_4 : Segment (row234.fastSlot terminal234) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part234_8 : Segment (row234.fastSlot terminal234) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part234_12 : Segment (row234.fastSlot terminal234) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part234_16 : Segment (row234.fastSlot terminal234) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part234_20 : Segment (row234.fastSlot terminal234) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part234_24 : Segment (row234.fastSlot terminal234) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part234_28 : Segment (row234.fastSlot terminal234) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part234_32 : Segment (row234.fastSlot terminal234) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part234_36 : Segment (row234.fastSlot terminal234) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part234_40 : Segment (row234.fastSlot terminal234) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part234_44 : Segment (row234.fastSlot terminal234) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part234_48 : Segment (row234.fastSlot terminal234) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part234_52 : Segment (row234.fastSlot terminal234) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part234_56 : Segment (row234.fastSlot terminal234) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part234_60 : Segment (row234.fastSlot terminal234) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay234 : row234.run terminal234 = true :=
  row234.run_of_fast_segment (by decide) terminal234 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part234_0 part234_4) (combine part234_8 part234_12)) (combine (combine part234_16 part234_20) (combine part234_24 part234_28))) (combine (combine (combine part234_32 part234_36) (combine part234_40 part234_44)) (combine (combine part234_48 part234_52) (combine part234_56 part234_60))))

end Levine.RankThreeLowCharts
