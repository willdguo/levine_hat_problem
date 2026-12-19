import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data18
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal313 (_ : Nat) (s : List Nat) := index313.lookupStars (RankThreeLowData.stars 313) s

theorem tags313 : row313.agrees = true := by kernel_check_true

private theorem part313_0 : Segment (row313.fastSlot terminal313) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part313_4 : Segment (row313.fastSlot terminal313) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part313_8 : Segment (row313.fastSlot terminal313) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part313_12 : Segment (row313.fastSlot terminal313) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part313_16 : Segment (row313.fastSlot terminal313) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part313_20 : Segment (row313.fastSlot terminal313) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part313_24 : Segment (row313.fastSlot terminal313) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part313_28 : Segment (row313.fastSlot terminal313) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part313_32 : Segment (row313.fastSlot terminal313) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part313_36 : Segment (row313.fastSlot terminal313) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part313_40 : Segment (row313.fastSlot terminal313) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part313_44 : Segment (row313.fastSlot terminal313) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part313_48 : Segment (row313.fastSlot terminal313) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part313_52 : Segment (row313.fastSlot terminal313) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part313_56 : Segment (row313.fastSlot terminal313) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part313_60 : Segment (row313.fastSlot terminal313) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay313 : row313.run terminal313 = true :=
  row313.run_of_fast_segment (by decide) terminal313 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part313_0 part313_4) (combine part313_8 part313_12)) (combine (combine part313_16 part313_20) (combine part313_24 part313_28))) (combine (combine (combine part313_32 part313_36) (combine part313_40 part313_44)) (combine (combine part313_48 part313_52) (combine part313_56 part313_60))))

end Levine.RankThreeLowCharts
