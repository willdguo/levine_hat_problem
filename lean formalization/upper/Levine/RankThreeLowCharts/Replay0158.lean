import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data10
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal158 (_ : Nat) (s : List Nat) := index158.lookupStars (RankThreeLowData.stars 158) s

theorem tags158 : row158.agrees = true := by kernel_check_true

private theorem part158_0 : Segment (row158.fastSlot terminal158) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part158_4 : Segment (row158.fastSlot terminal158) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part158_8 : Segment (row158.fastSlot terminal158) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part158_12 : Segment (row158.fastSlot terminal158) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part158_16 : Segment (row158.fastSlot terminal158) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part158_20 : Segment (row158.fastSlot terminal158) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part158_24 : Segment (row158.fastSlot terminal158) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part158_28 : Segment (row158.fastSlot terminal158) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part158_32 : Segment (row158.fastSlot terminal158) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part158_36 : Segment (row158.fastSlot terminal158) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part158_40 : Segment (row158.fastSlot terminal158) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part158_44 : Segment (row158.fastSlot terminal158) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part158_48 : Segment (row158.fastSlot terminal158) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part158_52 : Segment (row158.fastSlot terminal158) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part158_56 : Segment (row158.fastSlot terminal158) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part158_60 : Segment (row158.fastSlot terminal158) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay158 : row158.run terminal158 = true :=
  row158.run_of_fast_segment (by decide) terminal158 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part158_0 part158_4) (combine part158_8 part158_12)) (combine (combine part158_16 part158_20) (combine part158_24 part158_28))) (combine (combine (combine part158_32 part158_36) (combine part158_40 part158_44)) (combine (combine part158_48 part158_52) (combine part158_56 part158_60))))

end Levine.RankThreeLowCharts
