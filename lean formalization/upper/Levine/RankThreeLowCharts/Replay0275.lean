import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data15
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal275 (_ : Nat) (s : List Nat) := index275.lookupStars (RankThreeLowData.stars 275) s

theorem tags275 : row275.agrees = true := by kernel_check_true

private theorem part275_0 : Segment (row275.fastSlot terminal275) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part275_4 : Segment (row275.fastSlot terminal275) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part275_8 : Segment (row275.fastSlot terminal275) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part275_12 : Segment (row275.fastSlot terminal275) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part275_16 : Segment (row275.fastSlot terminal275) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part275_20 : Segment (row275.fastSlot terminal275) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part275_24 : Segment (row275.fastSlot terminal275) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part275_28 : Segment (row275.fastSlot terminal275) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part275_32 : Segment (row275.fastSlot terminal275) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part275_36 : Segment (row275.fastSlot terminal275) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part275_40 : Segment (row275.fastSlot terminal275) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part275_44 : Segment (row275.fastSlot terminal275) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part275_48 : Segment (row275.fastSlot terminal275) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part275_52 : Segment (row275.fastSlot terminal275) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part275_56 : Segment (row275.fastSlot terminal275) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part275_60 : Segment (row275.fastSlot terminal275) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay275 : row275.run terminal275 = true :=
  row275.run_of_fast_segment (by decide) terminal275 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part275_0 part275_4) (combine part275_8 part275_12)) (combine (combine part275_16 part275_20) (combine part275_24 part275_28))) (combine (combine (combine part275_32 part275_36) (combine part275_40 part275_44)) (combine (combine part275_48 part275_52) (combine part275_56 part275_60))))

end Levine.RankThreeLowCharts
