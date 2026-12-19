import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data04
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal58 (_ : Nat) (s : List Nat) := index58.lookupStars (RankThreeLowData.stars 58) s

theorem tags58 : row58.agrees = true := by kernel_check_true

private theorem part58_0 : Segment (row58.fastSlot terminal58) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part58_4 : Segment (row58.fastSlot terminal58) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part58_8 : Segment (row58.fastSlot terminal58) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part58_12 : Segment (row58.fastSlot terminal58) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part58_16 : Segment (row58.fastSlot terminal58) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part58_20 : Segment (row58.fastSlot terminal58) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part58_24 : Segment (row58.fastSlot terminal58) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part58_28 : Segment (row58.fastSlot terminal58) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part58_32 : Segment (row58.fastSlot terminal58) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part58_36 : Segment (row58.fastSlot terminal58) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part58_40 : Segment (row58.fastSlot terminal58) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part58_44 : Segment (row58.fastSlot terminal58) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part58_48 : Segment (row58.fastSlot terminal58) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part58_52 : Segment (row58.fastSlot terminal58) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part58_56 : Segment (row58.fastSlot terminal58) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part58_60 : Segment (row58.fastSlot terminal58) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay58 : row58.run terminal58 = true :=
  row58.run_of_fast_segment (by decide) terminal58 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part58_0 part58_4) (combine part58_8 part58_12)) (combine (combine part58_16 part58_20) (combine part58_24 part58_28))) (combine (combine (combine part58_32 part58_36) (combine part58_40 part58_44)) (combine (combine part58_48 part58_52) (combine part58_56 part58_60))))

end Levine.RankThreeLowCharts
