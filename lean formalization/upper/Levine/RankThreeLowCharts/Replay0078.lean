import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data05
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal78 (_ : Nat) (s : List Nat) := index78.lookupStars (RankThreeLowData.stars 78) s

theorem tags78 : row78.agrees = true := by kernel_check_true

private theorem part78_0 : Segment (row78.fastSlot terminal78) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part78_4 : Segment (row78.fastSlot terminal78) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part78_8 : Segment (row78.fastSlot terminal78) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part78_12 : Segment (row78.fastSlot terminal78) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part78_16 : Segment (row78.fastSlot terminal78) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part78_20 : Segment (row78.fastSlot terminal78) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part78_24 : Segment (row78.fastSlot terminal78) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part78_28 : Segment (row78.fastSlot terminal78) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part78_32 : Segment (row78.fastSlot terminal78) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part78_36 : Segment (row78.fastSlot terminal78) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part78_40 : Segment (row78.fastSlot terminal78) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part78_44 : Segment (row78.fastSlot terminal78) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part78_48 : Segment (row78.fastSlot terminal78) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part78_52 : Segment (row78.fastSlot terminal78) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part78_56 : Segment (row78.fastSlot terminal78) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part78_60 : Segment (row78.fastSlot terminal78) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay78 : row78.run terminal78 = true :=
  row78.run_of_fast_segment (by decide) terminal78 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part78_0 part78_4) (combine part78_8 part78_12)) (combine (combine part78_16 part78_20) (combine part78_24 part78_28))) (combine (combine (combine part78_32 part78_36) (combine part78_40 part78_44)) (combine (combine part78_48 part78_52) (combine part78_56 part78_60))))

end Levine.RankThreeLowCharts
