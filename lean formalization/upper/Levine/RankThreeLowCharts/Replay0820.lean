import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data41
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal820 (_ : Nat) (s : List Nat) := index820.lookupStars (RankThreeLowData.stars 820) s

theorem tags820 : row820.agrees = true := by kernel_check_true

private theorem part820_0 : Segment (row820.fastSlot terminal820) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part820_4 : Segment (row820.fastSlot terminal820) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part820_8 : Segment (row820.fastSlot terminal820) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part820_12 : Segment (row820.fastSlot terminal820) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part820_16 : Segment (row820.fastSlot terminal820) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part820_20 : Segment (row820.fastSlot terminal820) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part820_24 : Segment (row820.fastSlot terminal820) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part820_28 : Segment (row820.fastSlot terminal820) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part820_32 : Segment (row820.fastSlot terminal820) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part820_36 : Segment (row820.fastSlot terminal820) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part820_40 : Segment (row820.fastSlot terminal820) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part820_44 : Segment (row820.fastSlot terminal820) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part820_48 : Segment (row820.fastSlot terminal820) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part820_52 : Segment (row820.fastSlot terminal820) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part820_56 : Segment (row820.fastSlot terminal820) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part820_60 : Segment (row820.fastSlot terminal820) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay820 : row820.run terminal820 = true :=
  row820.run_of_fast_segment (by decide) terminal820 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part820_0 part820_4) (combine part820_8 part820_12)) (combine (combine part820_16 part820_20) (combine part820_24 part820_28))) (combine (combine (combine part820_32 part820_36) (combine part820_40 part820_44)) (combine (combine part820_48 part820_52) (combine part820_56 part820_60))))

end Levine.RankThreeLowCharts
