import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data16

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal293 (_ : Nat) (_ : List Nat) := false

theorem tags293 : row293.agrees = true := by kernel_check_true

private theorem part293_0 : Segment (row293.fastSlot terminal293) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part293_4 : Segment (row293.fastSlot terminal293) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part293_8 : Segment (row293.fastSlot terminal293) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part293_12 : Segment (row293.fastSlot terminal293) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part293_16 : Segment (row293.fastSlot terminal293) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part293_20 : Segment (row293.fastSlot terminal293) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part293_24 : Segment (row293.fastSlot terminal293) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part293_28 : Segment (row293.fastSlot terminal293) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part293_32 : Segment (row293.fastSlot terminal293) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part293_36 : Segment (row293.fastSlot terminal293) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part293_40 : Segment (row293.fastSlot terminal293) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part293_44 : Segment (row293.fastSlot terminal293) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part293_48 : Segment (row293.fastSlot terminal293) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part293_52 : Segment (row293.fastSlot terminal293) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part293_56 : Segment (row293.fastSlot terminal293) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part293_60 : Segment (row293.fastSlot terminal293) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay293 : row293.run terminal293 = true :=
  row293.run_of_fast_segment (by decide) terminal293 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part293_0 part293_4) (combine part293_8 part293_12)) (combine (combine part293_16 part293_20) (combine part293_24 part293_28))) (combine (combine (combine part293_32 part293_36) (combine part293_40 part293_44)) (combine (combine part293_48 part293_52) (combine part293_56 part293_60))))

end Levine.RankThreeLowCharts
