import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data13
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal241 (_ : Nat) (s : List Nat) := index241.lookupStars (RankThreeLowData.stars 241) s

theorem tags241 : row241.agrees = true := by kernel_check_true

private theorem part241_0 : Segment (row241.fastSlot terminal241) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part241_4 : Segment (row241.fastSlot terminal241) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part241_8 : Segment (row241.fastSlot terminal241) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part241_12 : Segment (row241.fastSlot terminal241) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part241_16 : Segment (row241.fastSlot terminal241) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part241_20 : Segment (row241.fastSlot terminal241) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part241_24 : Segment (row241.fastSlot terminal241) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part241_28 : Segment (row241.fastSlot terminal241) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part241_32 : Segment (row241.fastSlot terminal241) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part241_36 : Segment (row241.fastSlot terminal241) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part241_40 : Segment (row241.fastSlot terminal241) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part241_44 : Segment (row241.fastSlot terminal241) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part241_48 : Segment (row241.fastSlot terminal241) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part241_52 : Segment (row241.fastSlot terminal241) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part241_56 : Segment (row241.fastSlot terminal241) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part241_60 : Segment (row241.fastSlot terminal241) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay241 : row241.run terminal241 = true :=
  row241.run_of_fast_segment (by decide) terminal241 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part241_0 part241_4) (combine part241_8 part241_12)) (combine (combine part241_16 part241_20) (combine part241_24 part241_28))) (combine (combine (combine part241_32 part241_36) (combine part241_40 part241_44)) (combine (combine part241_48 part241_52) (combine part241_56 part241_60))))

end Levine.RankThreeLowCharts
