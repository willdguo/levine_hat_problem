import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data15

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal269 (_ : Nat) (_ : List Nat) := false

theorem tags269 : row269.agrees = true := by kernel_check_true

private theorem part269_0 : Segment (row269.fastSlot terminal269) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part269_4 : Segment (row269.fastSlot terminal269) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part269_8 : Segment (row269.fastSlot terminal269) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part269_12 : Segment (row269.fastSlot terminal269) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part269_16 : Segment (row269.fastSlot terminal269) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part269_20 : Segment (row269.fastSlot terminal269) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part269_24 : Segment (row269.fastSlot terminal269) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part269_28 : Segment (row269.fastSlot terminal269) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part269_32 : Segment (row269.fastSlot terminal269) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part269_36 : Segment (row269.fastSlot terminal269) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part269_40 : Segment (row269.fastSlot terminal269) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part269_44 : Segment (row269.fastSlot terminal269) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part269_48 : Segment (row269.fastSlot terminal269) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part269_52 : Segment (row269.fastSlot terminal269) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part269_56 : Segment (row269.fastSlot terminal269) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part269_60 : Segment (row269.fastSlot terminal269) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay269 : row269.run terminal269 = true :=
  row269.run_of_fast_segment (by decide) terminal269 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part269_0 part269_4) (combine part269_8 part269_12)) (combine (combine part269_16 part269_20) (combine part269_24 part269_28))) (combine (combine (combine part269_32 part269_36) (combine part269_40 part269_44)) (combine (combine part269_48 part269_52) (combine part269_56 part269_60))))

end Levine.RankThreeLowCharts
