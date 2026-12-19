import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data42
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal850 (_ : Nat) (s : List Nat) := index850.lookupStars (RankThreeLowData.stars 850) s

theorem tags850 : row850.agrees = true := by kernel_check_true

private theorem part850_0 : Segment (row850.fastSlot terminal850) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part850_4 : Segment (row850.fastSlot terminal850) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part850_8 : Segment (row850.fastSlot terminal850) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part850_12 : Segment (row850.fastSlot terminal850) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part850_16 : Segment (row850.fastSlot terminal850) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part850_20 : Segment (row850.fastSlot terminal850) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part850_24 : Segment (row850.fastSlot terminal850) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part850_28 : Segment (row850.fastSlot terminal850) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part850_32 : Segment (row850.fastSlot terminal850) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part850_36 : Segment (row850.fastSlot terminal850) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part850_40 : Segment (row850.fastSlot terminal850) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part850_44 : Segment (row850.fastSlot terminal850) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part850_48 : Segment (row850.fastSlot terminal850) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part850_52 : Segment (row850.fastSlot terminal850) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part850_56 : Segment (row850.fastSlot terminal850) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part850_60 : Segment (row850.fastSlot terminal850) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay850 : row850.run terminal850 = true :=
  row850.run_of_fast_segment (by decide) terminal850 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part850_0 part850_4) (combine part850_8 part850_12)) (combine (combine part850_16 part850_20) (combine part850_24 part850_28))) (combine (combine (combine part850_32 part850_36) (combine part850_40 part850_44)) (combine (combine part850_48 part850_52) (combine part850_56 part850_60))))

end Levine.RankThreeLowCharts
