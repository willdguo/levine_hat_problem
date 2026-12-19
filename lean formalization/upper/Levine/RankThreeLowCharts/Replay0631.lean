import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data35
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal631 (_ : Nat) (s : List Nat) := index631.lookupStars (RankThreeLowData.stars 631) s

theorem tags631 : row631.agrees = true := by kernel_check_true

private theorem part631_0 : Segment (row631.fastSlot terminal631) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part631_4 : Segment (row631.fastSlot terminal631) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part631_8 : Segment (row631.fastSlot terminal631) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part631_12 : Segment (row631.fastSlot terminal631) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part631_16 : Segment (row631.fastSlot terminal631) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part631_20 : Segment (row631.fastSlot terminal631) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part631_24 : Segment (row631.fastSlot terminal631) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part631_28 : Segment (row631.fastSlot terminal631) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part631_32 : Segment (row631.fastSlot terminal631) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part631_36 : Segment (row631.fastSlot terminal631) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part631_40 : Segment (row631.fastSlot terminal631) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part631_44 : Segment (row631.fastSlot terminal631) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part631_48 : Segment (row631.fastSlot terminal631) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part631_52 : Segment (row631.fastSlot terminal631) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part631_56 : Segment (row631.fastSlot terminal631) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part631_60 : Segment (row631.fastSlot terminal631) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay631 : row631.run terminal631 = true :=
  row631.run_of_fast_segment (by decide) terminal631 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part631_0 part631_4) (combine part631_8 part631_12)) (combine (combine part631_16 part631_20) (combine part631_24 part631_28))) (combine (combine (combine part631_32 part631_36) (combine part631_40 part631_44)) (combine (combine part631_48 part631_52) (combine part631_56 part631_60))))

end Levine.RankThreeLowCharts
