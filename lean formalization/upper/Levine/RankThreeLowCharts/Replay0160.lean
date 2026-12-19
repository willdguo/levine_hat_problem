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

def terminal160 (_ : Nat) (s : List Nat) := index160.lookupStars (RankThreeLowData.stars 160) s

theorem tags160 : row160.agrees = true := by kernel_check_true

private theorem part160_0 : Segment (row160.fastSlot terminal160) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part160_4 : Segment (row160.fastSlot terminal160) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part160_8 : Segment (row160.fastSlot terminal160) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part160_12 : Segment (row160.fastSlot terminal160) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part160_16 : Segment (row160.fastSlot terminal160) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part160_20 : Segment (row160.fastSlot terminal160) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part160_24 : Segment (row160.fastSlot terminal160) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part160_28 : Segment (row160.fastSlot terminal160) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part160_32 : Segment (row160.fastSlot terminal160) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part160_36 : Segment (row160.fastSlot terminal160) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part160_40 : Segment (row160.fastSlot terminal160) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part160_44 : Segment (row160.fastSlot terminal160) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part160_48 : Segment (row160.fastSlot terminal160) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part160_52 : Segment (row160.fastSlot terminal160) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part160_56 : Segment (row160.fastSlot terminal160) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part160_60 : Segment (row160.fastSlot terminal160) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay160 : row160.run terminal160 = true :=
  row160.run_of_fast_segment (by decide) terminal160 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part160_0 part160_4) (combine part160_8 part160_12)) (combine (combine part160_16 part160_20) (combine part160_24 part160_28))) (combine (combine (combine part160_32 part160_36) (combine part160_40 part160_44)) (combine (combine part160_48 part160_52) (combine part160_56 part160_60))))

end Levine.RankThreeLowCharts
