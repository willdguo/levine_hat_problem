import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data24
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal402 (_ : Nat) (s : List Nat) := index402.lookupStars (RankThreeLowData.stars 402) s

theorem tags402 : row402.agrees = true := by kernel_check_true

private theorem part402_0 : Segment (row402.fastSlot terminal402) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part402_4 : Segment (row402.fastSlot terminal402) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part402_8 : Segment (row402.fastSlot terminal402) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part402_12 : Segment (row402.fastSlot terminal402) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part402_16 : Segment (row402.fastSlot terminal402) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part402_20 : Segment (row402.fastSlot terminal402) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part402_24 : Segment (row402.fastSlot terminal402) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part402_28 : Segment (row402.fastSlot terminal402) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part402_32 : Segment (row402.fastSlot terminal402) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part402_36 : Segment (row402.fastSlot terminal402) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part402_40 : Segment (row402.fastSlot terminal402) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part402_44 : Segment (row402.fastSlot terminal402) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part402_48 : Segment (row402.fastSlot terminal402) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part402_52 : Segment (row402.fastSlot terminal402) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part402_56 : Segment (row402.fastSlot terminal402) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part402_60 : Segment (row402.fastSlot terminal402) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay402 : row402.run terminal402 = true :=
  row402.run_of_fast_segment (by decide) terminal402 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part402_0 part402_4) (combine part402_8 part402_12)) (combine (combine part402_16 part402_20) (combine part402_24 part402_28))) (combine (combine (combine part402_32 part402_36) (combine part402_40 part402_44)) (combine (combine part402_48 part402_52) (combine part402_56 part402_60))))

end Levine.RankThreeLowCharts
