import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data29
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal502 (_ : Nat) (s : List Nat) := index502.lookupStars (RankThreeLowData.stars 502) s

theorem tags502 : row502.agrees = true := by kernel_check_true

private theorem part502_0 : Segment (row502.fastSlot terminal502) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part502_4 : Segment (row502.fastSlot terminal502) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part502_8 : Segment (row502.fastSlot terminal502) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part502_12 : Segment (row502.fastSlot terminal502) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part502_16 : Segment (row502.fastSlot terminal502) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part502_20 : Segment (row502.fastSlot terminal502) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part502_24 : Segment (row502.fastSlot terminal502) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part502_28 : Segment (row502.fastSlot terminal502) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part502_32 : Segment (row502.fastSlot terminal502) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part502_36 : Segment (row502.fastSlot terminal502) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part502_40 : Segment (row502.fastSlot terminal502) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part502_44 : Segment (row502.fastSlot terminal502) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part502_48 : Segment (row502.fastSlot terminal502) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part502_52 : Segment (row502.fastSlot terminal502) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part502_56 : Segment (row502.fastSlot terminal502) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part502_60 : Segment (row502.fastSlot terminal502) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay502 : row502.run terminal502 = true :=
  row502.run_of_fast_segment (by decide) terminal502 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part502_0 part502_4) (combine part502_8 part502_12)) (combine (combine part502_16 part502_20) (combine part502_24 part502_28))) (combine (combine (combine part502_32 part502_36) (combine part502_40 part502_44)) (combine (combine part502_48 part502_52) (combine part502_56 part502_60))))

end Levine.RankThreeLowCharts
