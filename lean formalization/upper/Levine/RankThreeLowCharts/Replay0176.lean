import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data11

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal176 (_ : Nat) (_ : List Nat) := false

theorem tags176 : row176.agrees = true := by kernel_check_true

private theorem part176_0 : Segment (row176.fastSlot terminal176) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part176_4 : Segment (row176.fastSlot terminal176) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part176_8 : Segment (row176.fastSlot terminal176) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part176_12 : Segment (row176.fastSlot terminal176) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part176_16 : Segment (row176.fastSlot terminal176) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part176_20 : Segment (row176.fastSlot terminal176) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part176_24 : Segment (row176.fastSlot terminal176) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part176_28 : Segment (row176.fastSlot terminal176) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part176_32 : Segment (row176.fastSlot terminal176) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part176_36 : Segment (row176.fastSlot terminal176) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part176_40 : Segment (row176.fastSlot terminal176) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part176_44 : Segment (row176.fastSlot terminal176) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part176_48 : Segment (row176.fastSlot terminal176) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part176_52 : Segment (row176.fastSlot terminal176) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part176_56 : Segment (row176.fastSlot terminal176) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part176_60 : Segment (row176.fastSlot terminal176) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay176 : row176.run terminal176 = true :=
  row176.run_of_fast_segment (by decide) terminal176 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part176_0 part176_4) (combine part176_8 part176_12)) (combine (combine part176_16 part176_20) (combine part176_24 part176_28))) (combine (combine (combine part176_32 part176_36) (combine part176_40 part176_44)) (combine (combine part176_48 part176_52) (combine part176_56 part176_60))))

end Levine.RankThreeLowCharts
