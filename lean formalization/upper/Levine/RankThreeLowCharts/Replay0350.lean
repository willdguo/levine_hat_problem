import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data20
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal350 (_ : Nat) (s : List Nat) := index350.lookupStars (RankThreeLowData.stars 350) s

theorem tags350 : row350.agrees = true := by kernel_check_true

private theorem part350_0 : Segment (row350.fastSlot terminal350) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part350_4 : Segment (row350.fastSlot terminal350) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part350_8 : Segment (row350.fastSlot terminal350) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part350_12 : Segment (row350.fastSlot terminal350) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part350_16 : Segment (row350.fastSlot terminal350) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part350_20 : Segment (row350.fastSlot terminal350) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part350_24 : Segment (row350.fastSlot terminal350) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part350_28 : Segment (row350.fastSlot terminal350) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part350_32 : Segment (row350.fastSlot terminal350) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part350_36 : Segment (row350.fastSlot terminal350) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part350_40 : Segment (row350.fastSlot terminal350) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part350_44 : Segment (row350.fastSlot terminal350) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part350_48 : Segment (row350.fastSlot terminal350) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part350_52 : Segment (row350.fastSlot terminal350) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part350_56 : Segment (row350.fastSlot terminal350) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part350_60 : Segment (row350.fastSlot terminal350) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay350 : row350.run terminal350 = true :=
  row350.run_of_fast_segment (by decide) terminal350 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part350_0 part350_4) (combine part350_8 part350_12)) (combine (combine part350_16 part350_20) (combine part350_24 part350_28))) (combine (combine (combine part350_32 part350_36) (combine part350_40 part350_44)) (combine (combine part350_48 part350_52) (combine part350_56 part350_60))))

end Levine.RankThreeLowCharts
