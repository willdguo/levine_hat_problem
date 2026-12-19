import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data29
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal493 (_ : Nat) (s : List Nat) := index493.lookupStars (RankThreeLowData.stars 493) s

theorem tags493 : row493.agrees = true := by kernel_check_true

private theorem part493_0 : Segment (row493.fastSlot terminal493) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part493_4 : Segment (row493.fastSlot terminal493) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part493_8 : Segment (row493.fastSlot terminal493) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part493_12 : Segment (row493.fastSlot terminal493) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part493_16 : Segment (row493.fastSlot terminal493) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part493_20 : Segment (row493.fastSlot terminal493) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part493_24 : Segment (row493.fastSlot terminal493) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part493_28 : Segment (row493.fastSlot terminal493) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part493_32 : Segment (row493.fastSlot terminal493) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part493_36 : Segment (row493.fastSlot terminal493) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part493_40 : Segment (row493.fastSlot terminal493) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part493_44 : Segment (row493.fastSlot terminal493) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part493_48 : Segment (row493.fastSlot terminal493) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part493_52 : Segment (row493.fastSlot terminal493) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part493_56 : Segment (row493.fastSlot terminal493) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part493_60 : Segment (row493.fastSlot terminal493) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay493 : row493.run terminal493 = true :=
  row493.run_of_fast_segment (by decide) terminal493 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part493_0 part493_4) (combine part493_8 part493_12)) (combine (combine part493_16 part493_20) (combine part493_24 part493_28))) (combine (combine (combine part493_32 part493_36) (combine part493_40 part493_44)) (combine (combine part493_48 part493_52) (combine part493_56 part493_60))))

end Levine.RankThreeLowCharts
