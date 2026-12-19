import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data11
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal174 (_ : Nat) (s : List Nat) := index174.lookupStars (RankThreeLowData.stars 174) s

theorem tags174 : row174.agrees = true := by kernel_check_true

private theorem part174_0 : Segment (row174.fastSlot terminal174) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part174_4 : Segment (row174.fastSlot terminal174) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part174_8 : Segment (row174.fastSlot terminal174) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part174_12 : Segment (row174.fastSlot terminal174) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part174_16 : Segment (row174.fastSlot terminal174) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part174_20 : Segment (row174.fastSlot terminal174) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part174_24 : Segment (row174.fastSlot terminal174) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part174_28 : Segment (row174.fastSlot terminal174) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part174_32 : Segment (row174.fastSlot terminal174) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part174_36 : Segment (row174.fastSlot terminal174) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part174_40 : Segment (row174.fastSlot terminal174) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part174_44 : Segment (row174.fastSlot terminal174) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part174_48 : Segment (row174.fastSlot terminal174) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part174_52 : Segment (row174.fastSlot terminal174) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part174_56 : Segment (row174.fastSlot terminal174) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part174_60 : Segment (row174.fastSlot terminal174) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay174 : row174.run terminal174 = true :=
  row174.run_of_fast_segment (by decide) terminal174 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part174_0 part174_4) (combine part174_8 part174_12)) (combine (combine part174_16 part174_20) (combine part174_24 part174_28))) (combine (combine (combine part174_32 part174_36) (combine part174_40 part174_44)) (combine (combine part174_48 part174_52) (combine part174_56 part174_60))))

end Levine.RankThreeLowCharts
