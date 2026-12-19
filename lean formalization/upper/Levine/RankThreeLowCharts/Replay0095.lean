import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data06
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal95 (_ : Nat) (s : List Nat) := index95.lookupStars (RankThreeLowData.stars 95) s

theorem tags95 : row95.agrees = true := by kernel_check_true

private theorem part95_0 : Segment (row95.fastSlot terminal95) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part95_4 : Segment (row95.fastSlot terminal95) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part95_8 : Segment (row95.fastSlot terminal95) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part95_12 : Segment (row95.fastSlot terminal95) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part95_16 : Segment (row95.fastSlot terminal95) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part95_20 : Segment (row95.fastSlot terminal95) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part95_24 : Segment (row95.fastSlot terminal95) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part95_28 : Segment (row95.fastSlot terminal95) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part95_32 : Segment (row95.fastSlot terminal95) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part95_36 : Segment (row95.fastSlot terminal95) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part95_40 : Segment (row95.fastSlot terminal95) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part95_44 : Segment (row95.fastSlot terminal95) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part95_48 : Segment (row95.fastSlot terminal95) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part95_52 : Segment (row95.fastSlot terminal95) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part95_56 : Segment (row95.fastSlot terminal95) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part95_60 : Segment (row95.fastSlot terminal95) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay95 : row95.run terminal95 = true :=
  row95.run_of_fast_segment (by decide) terminal95 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part95_0 part95_4) (combine part95_8 part95_12)) (combine (combine part95_16 part95_20) (combine part95_24 part95_28))) (combine (combine (combine part95_32 part95_36) (combine part95_40 part95_44)) (combine (combine part95_48 part95_52) (combine part95_56 part95_60))))

end Levine.RankThreeLowCharts
