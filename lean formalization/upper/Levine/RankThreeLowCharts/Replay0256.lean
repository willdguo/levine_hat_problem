import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data14
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal256 (_ : Nat) (s : List Nat) := index256.lookupStars (RankThreeLowData.stars 256) s

theorem tags256 : row256.agrees = true := by kernel_check_true

private theorem part256_0 : Segment (row256.fastSlot terminal256) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part256_4 : Segment (row256.fastSlot terminal256) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part256_8 : Segment (row256.fastSlot terminal256) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part256_12 : Segment (row256.fastSlot terminal256) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part256_16 : Segment (row256.fastSlot terminal256) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part256_20 : Segment (row256.fastSlot terminal256) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part256_24 : Segment (row256.fastSlot terminal256) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part256_28 : Segment (row256.fastSlot terminal256) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part256_32 : Segment (row256.fastSlot terminal256) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part256_36 : Segment (row256.fastSlot terminal256) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part256_40 : Segment (row256.fastSlot terminal256) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part256_44 : Segment (row256.fastSlot terminal256) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part256_48 : Segment (row256.fastSlot terminal256) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part256_52 : Segment (row256.fastSlot terminal256) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part256_56 : Segment (row256.fastSlot terminal256) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part256_60 : Segment (row256.fastSlot terminal256) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay256 : row256.run terminal256 = true :=
  row256.run_of_fast_segment (by decide) terminal256 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part256_0 part256_4) (combine part256_8 part256_12)) (combine (combine part256_16 part256_20) (combine part256_24 part256_28))) (combine (combine (combine part256_32 part256_36) (combine part256_40 part256_44)) (combine (combine part256_48 part256_52) (combine part256_56 part256_60))))

end Levine.RankThreeLowCharts
