import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data06

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal98 (_ : Nat) (_ : List Nat) := false

theorem tags98 : row98.agrees = true := by kernel_check_true

private theorem part98_0 : Segment (row98.fastSlot terminal98) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part98_4 : Segment (row98.fastSlot terminal98) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part98_8 : Segment (row98.fastSlot terminal98) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part98_12 : Segment (row98.fastSlot terminal98) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part98_16 : Segment (row98.fastSlot terminal98) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part98_20 : Segment (row98.fastSlot terminal98) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part98_24 : Segment (row98.fastSlot terminal98) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part98_28 : Segment (row98.fastSlot terminal98) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part98_32 : Segment (row98.fastSlot terminal98) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part98_36 : Segment (row98.fastSlot terminal98) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part98_40 : Segment (row98.fastSlot terminal98) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part98_44 : Segment (row98.fastSlot terminal98) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part98_48 : Segment (row98.fastSlot terminal98) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part98_52 : Segment (row98.fastSlot terminal98) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part98_56 : Segment (row98.fastSlot terminal98) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part98_60 : Segment (row98.fastSlot terminal98) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay98 : row98.run terminal98 = true :=
  row98.run_of_fast_segment (by decide) terminal98 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part98_0 part98_4) (combine part98_8 part98_12)) (combine (combine part98_16 part98_20) (combine part98_24 part98_28))) (combine (combine (combine part98_32 part98_36) (combine part98_40 part98_44)) (combine (combine part98_48 part98_52) (combine part98_56 part98_60))))

end Levine.RankThreeLowCharts
