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

def terminal899 (_ : Nat) (s : List Nat) := index899.lookupStars (RankThreeLowData.stars 899) s

theorem tags899 : row899.agrees = true := by kernel_check_true

private theorem part899_0 : Segment (row899.fastSlot terminal899) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part899_4 : Segment (row899.fastSlot terminal899) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part899_8 : Segment (row899.fastSlot terminal899) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part899_12 : Segment (row899.fastSlot terminal899) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part899_16 : Segment (row899.fastSlot terminal899) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part899_20 : Segment (row899.fastSlot terminal899) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part899_24 : Segment (row899.fastSlot terminal899) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part899_28 : Segment (row899.fastSlot terminal899) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part899_32 : Segment (row899.fastSlot terminal899) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part899_36 : Segment (row899.fastSlot terminal899) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part899_40 : Segment (row899.fastSlot terminal899) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part899_44 : Segment (row899.fastSlot terminal899) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part899_48 : Segment (row899.fastSlot terminal899) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part899_52 : Segment (row899.fastSlot terminal899) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part899_56 : Segment (row899.fastSlot terminal899) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part899_60 : Segment (row899.fastSlot terminal899) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay899 : row899.run terminal899 = true :=
  row899.run_of_fast_segment (by decide) terminal899 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part899_0 part899_4) (combine part899_8 part899_12)) (combine (combine part899_16 part899_20) (combine part899_24 part899_28))) (combine (combine (combine part899_32 part899_36) (combine part899_40 part899_44)) (combine (combine part899_48 part899_52) (combine part899_56 part899_60))))

end Levine.RankThreeLowCharts
