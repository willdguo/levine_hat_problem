import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data34

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal586 (_ : Nat) (_ : List Nat) := false

theorem tags586 : row586.agrees = true := by kernel_check_true

private theorem part586_0 : Segment (row586.fastSlot terminal586) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part586_4 : Segment (row586.fastSlot terminal586) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part586_8 : Segment (row586.fastSlot terminal586) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part586_12 : Segment (row586.fastSlot terminal586) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part586_16 : Segment (row586.fastSlot terminal586) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part586_20 : Segment (row586.fastSlot terminal586) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part586_24 : Segment (row586.fastSlot terminal586) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part586_28 : Segment (row586.fastSlot terminal586) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part586_32 : Segment (row586.fastSlot terminal586) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part586_36 : Segment (row586.fastSlot terminal586) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part586_40 : Segment (row586.fastSlot terminal586) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part586_44 : Segment (row586.fastSlot terminal586) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part586_48 : Segment (row586.fastSlot terminal586) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part586_52 : Segment (row586.fastSlot terminal586) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part586_56 : Segment (row586.fastSlot terminal586) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part586_60 : Segment (row586.fastSlot terminal586) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay586 : row586.run terminal586 = true :=
  row586.run_of_fast_segment (by decide) terminal586 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part586_0 part586_4) (combine part586_8 part586_12)) (combine (combine part586_16 part586_20) (combine part586_24 part586_28))) (combine (combine (combine part586_32 part586_36) (combine part586_40 part586_44)) (combine (combine part586_48 part586_52) (combine part586_56 part586_60))))

end Levine.RankThreeLowCharts
