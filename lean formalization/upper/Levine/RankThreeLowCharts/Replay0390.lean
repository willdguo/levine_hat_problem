import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data23

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal390 (_ : Nat) (_ : List Nat) := false

theorem tags390 : row390.agrees = true := by kernel_check_true

private theorem part390_0 : Segment (row390.fastSlot terminal390) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part390_4 : Segment (row390.fastSlot terminal390) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part390_8 : Segment (row390.fastSlot terminal390) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part390_12 : Segment (row390.fastSlot terminal390) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part390_16 : Segment (row390.fastSlot terminal390) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part390_20 : Segment (row390.fastSlot terminal390) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part390_24 : Segment (row390.fastSlot terminal390) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part390_28 : Segment (row390.fastSlot terminal390) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part390_32 : Segment (row390.fastSlot terminal390) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part390_36 : Segment (row390.fastSlot terminal390) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part390_40 : Segment (row390.fastSlot terminal390) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part390_44 : Segment (row390.fastSlot terminal390) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part390_48 : Segment (row390.fastSlot terminal390) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part390_52 : Segment (row390.fastSlot terminal390) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part390_56 : Segment (row390.fastSlot terminal390) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part390_60 : Segment (row390.fastSlot terminal390) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay390 : row390.run terminal390 = true :=
  row390.run_of_fast_segment (by decide) terminal390 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part390_0 part390_4) (combine part390_8 part390_12)) (combine (combine part390_16 part390_20) (combine part390_24 part390_28))) (combine (combine (combine part390_32 part390_36) (combine part390_40 part390_44)) (combine (combine part390_48 part390_52) (combine part390_56 part390_60))))

end Levine.RankThreeLowCharts
