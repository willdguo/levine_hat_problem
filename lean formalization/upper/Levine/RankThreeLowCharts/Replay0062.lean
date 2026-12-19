import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data04

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal62 (_ : Nat) (_ : List Nat) := false

theorem tags62 : row62.agrees = true := by kernel_check_true

private theorem part62_0 : Segment (row62.fastSlot terminal62) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part62_4 : Segment (row62.fastSlot terminal62) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part62_8 : Segment (row62.fastSlot terminal62) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part62_12 : Segment (row62.fastSlot terminal62) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part62_16 : Segment (row62.fastSlot terminal62) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part62_20 : Segment (row62.fastSlot terminal62) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part62_24 : Segment (row62.fastSlot terminal62) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part62_28 : Segment (row62.fastSlot terminal62) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part62_32 : Segment (row62.fastSlot terminal62) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part62_36 : Segment (row62.fastSlot terminal62) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part62_40 : Segment (row62.fastSlot terminal62) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part62_44 : Segment (row62.fastSlot terminal62) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part62_48 : Segment (row62.fastSlot terminal62) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part62_52 : Segment (row62.fastSlot terminal62) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part62_56 : Segment (row62.fastSlot terminal62) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part62_60 : Segment (row62.fastSlot terminal62) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay62 : row62.run terminal62 = true :=
  row62.run_of_fast_segment (by decide) terminal62 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part62_0 part62_4) (combine part62_8 part62_12)) (combine (combine part62_16 part62_20) (combine part62_24 part62_28))) (combine (combine (combine part62_32 part62_36) (combine part62_40 part62_44)) (combine (combine part62_48 part62_52) (combine part62_56 part62_60))))

end Levine.RankThreeLowCharts
