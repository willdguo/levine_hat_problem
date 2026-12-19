import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data37

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal668 (_ : Nat) (_ : List Nat) := false

theorem tags668 : row668.agrees = true := by kernel_check_true

private theorem part668_0 : Segment (row668.fastSlot terminal668) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part668_4 : Segment (row668.fastSlot terminal668) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part668_8 : Segment (row668.fastSlot terminal668) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part668_12 : Segment (row668.fastSlot terminal668) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part668_16 : Segment (row668.fastSlot terminal668) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part668_20 : Segment (row668.fastSlot terminal668) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part668_24 : Segment (row668.fastSlot terminal668) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part668_28 : Segment (row668.fastSlot terminal668) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part668_32 : Segment (row668.fastSlot terminal668) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part668_36 : Segment (row668.fastSlot terminal668) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part668_40 : Segment (row668.fastSlot terminal668) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part668_44 : Segment (row668.fastSlot terminal668) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part668_48 : Segment (row668.fastSlot terminal668) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part668_52 : Segment (row668.fastSlot terminal668) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part668_56 : Segment (row668.fastSlot terminal668) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part668_60 : Segment (row668.fastSlot terminal668) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay668 : row668.run terminal668 = true :=
  row668.run_of_fast_segment (by decide) terminal668 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part668_0 part668_4) (combine part668_8 part668_12)) (combine (combine part668_16 part668_20) (combine part668_24 part668_28))) (combine (combine (combine part668_32 part668_36) (combine part668_40 part668_44)) (combine (combine part668_48 part668_52) (combine part668_56 part668_60))))

end Levine.RankThreeLowCharts
