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

def terminal227 (_ : Nat) (s : List Nat) := index227.lookupStars (RankThreeLowData.stars 227) s

theorem tags227 : row227.agrees = true := by kernel_check_true

private theorem part227_0 : Segment (row227.fastSlot terminal227) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part227_4 : Segment (row227.fastSlot terminal227) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part227_8 : Segment (row227.fastSlot terminal227) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part227_12 : Segment (row227.fastSlot terminal227) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part227_16 : Segment (row227.fastSlot terminal227) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part227_20 : Segment (row227.fastSlot terminal227) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part227_24 : Segment (row227.fastSlot terminal227) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part227_28 : Segment (row227.fastSlot terminal227) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part227_32 : Segment (row227.fastSlot terminal227) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part227_36 : Segment (row227.fastSlot terminal227) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part227_40 : Segment (row227.fastSlot terminal227) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part227_44 : Segment (row227.fastSlot terminal227) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part227_48 : Segment (row227.fastSlot terminal227) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part227_52 : Segment (row227.fastSlot terminal227) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part227_56 : Segment (row227.fastSlot terminal227) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part227_60 : Segment (row227.fastSlot terminal227) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay227 : row227.run terminal227 = true :=
  row227.run_of_fast_segment (by decide) terminal227 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part227_0 part227_4) (combine part227_8 part227_12)) (combine (combine part227_16 part227_20) (combine part227_24 part227_28))) (combine (combine (combine part227_32 part227_36) (combine part227_40 part227_44)) (combine (combine part227_48 part227_52) (combine part227_56 part227_60))))

end Levine.RankThreeLowCharts
