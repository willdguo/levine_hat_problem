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

def terminal219 (_ : Nat) (s : List Nat) := index219.lookupStars (RankThreeLowData.stars 219) s

theorem tags219 : row219.agrees = true := by kernel_check_true

private theorem part219_0 : Segment (row219.fastSlot terminal219) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part219_4 : Segment (row219.fastSlot terminal219) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part219_8 : Segment (row219.fastSlot terminal219) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part219_12 : Segment (row219.fastSlot terminal219) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part219_16 : Segment (row219.fastSlot terminal219) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part219_20 : Segment (row219.fastSlot terminal219) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part219_24 : Segment (row219.fastSlot terminal219) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part219_28 : Segment (row219.fastSlot terminal219) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part219_32 : Segment (row219.fastSlot terminal219) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part219_36 : Segment (row219.fastSlot terminal219) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part219_40 : Segment (row219.fastSlot terminal219) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part219_44 : Segment (row219.fastSlot terminal219) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part219_48 : Segment (row219.fastSlot terminal219) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part219_52 : Segment (row219.fastSlot terminal219) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part219_56 : Segment (row219.fastSlot terminal219) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part219_60 : Segment (row219.fastSlot terminal219) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay219 : row219.run terminal219 = true :=
  row219.run_of_fast_segment (by decide) terminal219 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part219_0 part219_4) (combine part219_8 part219_12)) (combine (combine part219_16 part219_20) (combine part219_24 part219_28))) (combine (combine (combine part219_32 part219_36) (combine part219_40 part219_44)) (combine (combine part219_48 part219_52) (combine part219_56 part219_60))))

end Levine.RankThreeLowCharts
