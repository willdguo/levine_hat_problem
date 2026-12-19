import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data26
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal445 (_ : Nat) (s : List Nat) := index445.lookupStars (RankThreeLowData.stars 445) s

theorem tags445 : row445.agrees = true := by kernel_check_true

private theorem part445_0 : Segment (row445.fastSlot terminal445) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part445_4 : Segment (row445.fastSlot terminal445) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part445_8 : Segment (row445.fastSlot terminal445) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part445_12 : Segment (row445.fastSlot terminal445) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part445_16 : Segment (row445.fastSlot terminal445) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part445_20 : Segment (row445.fastSlot terminal445) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part445_24 : Segment (row445.fastSlot terminal445) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part445_28 : Segment (row445.fastSlot terminal445) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part445_32 : Segment (row445.fastSlot terminal445) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part445_36 : Segment (row445.fastSlot terminal445) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part445_40 : Segment (row445.fastSlot terminal445) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part445_44 : Segment (row445.fastSlot terminal445) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part445_48 : Segment (row445.fastSlot terminal445) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part445_52 : Segment (row445.fastSlot terminal445) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part445_56 : Segment (row445.fastSlot terminal445) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part445_60 : Segment (row445.fastSlot terminal445) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay445 : row445.run terminal445 = true :=
  row445.run_of_fast_segment (by decide) terminal445 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part445_0 part445_4) (combine part445_8 part445_12)) (combine (combine part445_16 part445_20) (combine part445_24 part445_28))) (combine (combine (combine part445_32 part445_36) (combine part445_40 part445_44)) (combine (combine part445_48 part445_52) (combine part445_56 part445_60))))

end Levine.RankThreeLowCharts
