import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data30

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal508 (_ : Nat) (_ : List Nat) := false

theorem tags508 : row508.agrees = true := by kernel_check_true

private theorem part508_0 : Segment (row508.fastSlot terminal508) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part508_4 : Segment (row508.fastSlot terminal508) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part508_8 : Segment (row508.fastSlot terminal508) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part508_12 : Segment (row508.fastSlot terminal508) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part508_16 : Segment (row508.fastSlot terminal508) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part508_20 : Segment (row508.fastSlot terminal508) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part508_24 : Segment (row508.fastSlot terminal508) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part508_28 : Segment (row508.fastSlot terminal508) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part508_32 : Segment (row508.fastSlot terminal508) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part508_36 : Segment (row508.fastSlot terminal508) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part508_40 : Segment (row508.fastSlot terminal508) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part508_44 : Segment (row508.fastSlot terminal508) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part508_48 : Segment (row508.fastSlot terminal508) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part508_52 : Segment (row508.fastSlot terminal508) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part508_56 : Segment (row508.fastSlot terminal508) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part508_60 : Segment (row508.fastSlot terminal508) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay508 : row508.run terminal508 = true :=
  row508.run_of_fast_segment (by decide) terminal508 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part508_0 part508_4) (combine part508_8 part508_12)) (combine (combine part508_16 part508_20) (combine part508_24 part508_28))) (combine (combine (combine part508_32 part508_36) (combine part508_40 part508_44)) (combine (combine part508_48 part508_52) (combine part508_56 part508_60))))

end Levine.RankThreeLowCharts
