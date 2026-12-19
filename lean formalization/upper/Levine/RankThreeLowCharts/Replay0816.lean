import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data40
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal816 (_ : Nat) (s : List Nat) := index816.lookupStars (RankThreeLowData.stars 816) s

theorem tags816 : row816.agrees = true := by kernel_check_true

private theorem part816_0 : Segment (row816.fastSlot terminal816) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part816_4 : Segment (row816.fastSlot terminal816) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part816_8 : Segment (row816.fastSlot terminal816) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part816_12 : Segment (row816.fastSlot terminal816) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part816_16 : Segment (row816.fastSlot terminal816) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part816_20 : Segment (row816.fastSlot terminal816) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part816_24 : Segment (row816.fastSlot terminal816) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part816_28 : Segment (row816.fastSlot terminal816) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part816_32 : Segment (row816.fastSlot terminal816) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part816_36 : Segment (row816.fastSlot terminal816) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part816_40 : Segment (row816.fastSlot terminal816) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part816_44 : Segment (row816.fastSlot terminal816) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part816_48 : Segment (row816.fastSlot terminal816) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part816_52 : Segment (row816.fastSlot terminal816) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part816_56 : Segment (row816.fastSlot terminal816) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part816_60 : Segment (row816.fastSlot terminal816) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay816 : row816.run terminal816 = true :=
  row816.run_of_fast_segment (by decide) terminal816 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part816_0 part816_4) (combine part816_8 part816_12)) (combine (combine part816_16 part816_20) (combine part816_24 part816_28))) (combine (combine (combine part816_32 part816_36) (combine part816_40 part816_44)) (combine (combine part816_48 part816_52) (combine part816_56 part816_60))))

end Levine.RankThreeLowCharts
