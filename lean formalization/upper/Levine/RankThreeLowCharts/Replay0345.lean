import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data20

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal345 (_ : Nat) (_ : List Nat) := false

theorem tags345 : row345.agrees = true := by kernel_check_true

private theorem part345_0 : Segment (row345.fastSlot terminal345) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part345_4 : Segment (row345.fastSlot terminal345) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part345_8 : Segment (row345.fastSlot terminal345) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part345_12 : Segment (row345.fastSlot terminal345) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part345_16 : Segment (row345.fastSlot terminal345) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part345_20 : Segment (row345.fastSlot terminal345) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part345_24 : Segment (row345.fastSlot terminal345) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part345_28 : Segment (row345.fastSlot terminal345) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part345_32 : Segment (row345.fastSlot terminal345) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part345_36 : Segment (row345.fastSlot terminal345) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part345_40 : Segment (row345.fastSlot terminal345) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part345_44 : Segment (row345.fastSlot terminal345) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part345_48 : Segment (row345.fastSlot terminal345) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part345_52 : Segment (row345.fastSlot terminal345) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part345_56 : Segment (row345.fastSlot terminal345) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part345_60 : Segment (row345.fastSlot terminal345) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay345 : row345.run terminal345 = true :=
  row345.run_of_fast_segment (by decide) terminal345 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part345_0 part345_4) (combine part345_8 part345_12)) (combine (combine part345_16 part345_20) (combine part345_24 part345_28))) (combine (combine (combine part345_32 part345_36) (combine part345_40 part345_44)) (combine (combine part345_48 part345_52) (combine part345_56 part345_60))))

end Levine.RankThreeLowCharts
