import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data22
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal372 (_ : Nat) (s : List Nat) := index372.lookupStars (RankThreeLowData.stars 372) s

theorem tags372 : row372.agrees = true := by kernel_check_true

private theorem part372_0 : Segment (row372.fastSlot terminal372) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part372_4 : Segment (row372.fastSlot terminal372) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part372_8 : Segment (row372.fastSlot terminal372) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part372_12 : Segment (row372.fastSlot terminal372) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part372_16 : Segment (row372.fastSlot terminal372) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part372_20 : Segment (row372.fastSlot terminal372) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part372_24 : Segment (row372.fastSlot terminal372) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part372_28 : Segment (row372.fastSlot terminal372) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part372_32 : Segment (row372.fastSlot terminal372) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part372_36 : Segment (row372.fastSlot terminal372) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part372_40 : Segment (row372.fastSlot terminal372) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part372_44 : Segment (row372.fastSlot terminal372) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part372_48 : Segment (row372.fastSlot terminal372) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part372_52 : Segment (row372.fastSlot terminal372) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part372_56 : Segment (row372.fastSlot terminal372) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part372_60 : Segment (row372.fastSlot terminal372) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay372 : row372.run terminal372 = true :=
  row372.run_of_fast_segment (by decide) terminal372 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part372_0 part372_4) (combine part372_8 part372_12)) (combine (combine part372_16 part372_20) (combine part372_24 part372_28))) (combine (combine (combine part372_32 part372_36) (combine part372_40 part372_44)) (combine (combine part372_48 part372_52) (combine part372_56 part372_60))))

end Levine.RankThreeLowCharts
