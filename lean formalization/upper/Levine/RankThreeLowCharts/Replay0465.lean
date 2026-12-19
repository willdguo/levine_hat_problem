import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data27
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal465 (_ : Nat) (s : List Nat) := index465.lookupStars (RankThreeLowData.stars 465) s

theorem tags465 : row465.agrees = true := by kernel_check_true

private theorem part465_0 : Segment (row465.fastSlot terminal465) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part465_4 : Segment (row465.fastSlot terminal465) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part465_8 : Segment (row465.fastSlot terminal465) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part465_12 : Segment (row465.fastSlot terminal465) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part465_16 : Segment (row465.fastSlot terminal465) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part465_20 : Segment (row465.fastSlot terminal465) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part465_24 : Segment (row465.fastSlot terminal465) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part465_28 : Segment (row465.fastSlot terminal465) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part465_32 : Segment (row465.fastSlot terminal465) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part465_36 : Segment (row465.fastSlot terminal465) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part465_40 : Segment (row465.fastSlot terminal465) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part465_44 : Segment (row465.fastSlot terminal465) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part465_48 : Segment (row465.fastSlot terminal465) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part465_52 : Segment (row465.fastSlot terminal465) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part465_56 : Segment (row465.fastSlot terminal465) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part465_60 : Segment (row465.fastSlot terminal465) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay465 : row465.run terminal465 = true :=
  row465.run_of_fast_segment (by decide) terminal465 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part465_0 part465_4) (combine part465_8 part465_12)) (combine (combine part465_16 part465_20) (combine part465_24 part465_28))) (combine (combine (combine part465_32 part465_36) (combine part465_40 part465_44)) (combine (combine part465_48 part465_52) (combine part465_56 part465_60))))

end Levine.RankThreeLowCharts
