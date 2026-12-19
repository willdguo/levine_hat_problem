import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data39
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal735 (_ : Nat) (s : List Nat) := index735.lookupStars (RankThreeLowData.stars 735) s

theorem tags735 : row735.agrees = true := by kernel_check_true

private theorem part735_0 : Segment (row735.fastSlot terminal735) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part735_4 : Segment (row735.fastSlot terminal735) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part735_8 : Segment (row735.fastSlot terminal735) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part735_12 : Segment (row735.fastSlot terminal735) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part735_16 : Segment (row735.fastSlot terminal735) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part735_20 : Segment (row735.fastSlot terminal735) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part735_24 : Segment (row735.fastSlot terminal735) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part735_28 : Segment (row735.fastSlot terminal735) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part735_32 : Segment (row735.fastSlot terminal735) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part735_36 : Segment (row735.fastSlot terminal735) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part735_40 : Segment (row735.fastSlot terminal735) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part735_44 : Segment (row735.fastSlot terminal735) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part735_48 : Segment (row735.fastSlot terminal735) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part735_52 : Segment (row735.fastSlot terminal735) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part735_56 : Segment (row735.fastSlot terminal735) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part735_60 : Segment (row735.fastSlot terminal735) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay735 : row735.run terminal735 = true :=
  row735.run_of_fast_segment (by decide) terminal735 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part735_0 part735_4) (combine part735_8 part735_12)) (combine (combine part735_16 part735_20) (combine part735_24 part735_28))) (combine (combine (combine part735_32 part735_36) (combine part735_40 part735_44)) (combine (combine part735_48 part735_52) (combine part735_56 part735_60))))

end Levine.RankThreeLowCharts
