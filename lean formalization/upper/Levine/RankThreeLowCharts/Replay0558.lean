import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data32
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal558 (_ : Nat) (s : List Nat) := index558.lookupStars (RankThreeLowData.stars 558) s

theorem tags558 : row558.agrees = true := by kernel_check_true

private theorem part558_0 : Segment (row558.fastSlot terminal558) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part558_4 : Segment (row558.fastSlot terminal558) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part558_8 : Segment (row558.fastSlot terminal558) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part558_12 : Segment (row558.fastSlot terminal558) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part558_16 : Segment (row558.fastSlot terminal558) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part558_20 : Segment (row558.fastSlot terminal558) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part558_24 : Segment (row558.fastSlot terminal558) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part558_28 : Segment (row558.fastSlot terminal558) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part558_32 : Segment (row558.fastSlot terminal558) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part558_36 : Segment (row558.fastSlot terminal558) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part558_40 : Segment (row558.fastSlot terminal558) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part558_44 : Segment (row558.fastSlot terminal558) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part558_48 : Segment (row558.fastSlot terminal558) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part558_52 : Segment (row558.fastSlot terminal558) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part558_56 : Segment (row558.fastSlot terminal558) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part558_60 : Segment (row558.fastSlot terminal558) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay558 : row558.run terminal558 = true :=
  row558.run_of_fast_segment (by decide) terminal558 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part558_0 part558_4) (combine part558_8 part558_12)) (combine (combine part558_16 part558_20) (combine part558_24 part558_28))) (combine (combine (combine part558_32 part558_36) (combine part558_40 part558_44)) (combine (combine part558_48 part558_52) (combine part558_56 part558_60))))

end Levine.RankThreeLowCharts
