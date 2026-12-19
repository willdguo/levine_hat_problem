import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data42
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal889 (_ : Nat) (s : List Nat) := index889.lookupStars (RankThreeLowData.stars 889) s

theorem tags889 : row889.agrees = true := by kernel_check_true

private theorem part889_0 : Segment (row889.fastSlot terminal889) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part889_4 : Segment (row889.fastSlot terminal889) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part889_8 : Segment (row889.fastSlot terminal889) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part889_12 : Segment (row889.fastSlot terminal889) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part889_16 : Segment (row889.fastSlot terminal889) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part889_20 : Segment (row889.fastSlot terminal889) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part889_24 : Segment (row889.fastSlot terminal889) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part889_28 : Segment (row889.fastSlot terminal889) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part889_32 : Segment (row889.fastSlot terminal889) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part889_36 : Segment (row889.fastSlot terminal889) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part889_40 : Segment (row889.fastSlot terminal889) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part889_44 : Segment (row889.fastSlot terminal889) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part889_48 : Segment (row889.fastSlot terminal889) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part889_52 : Segment (row889.fastSlot terminal889) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part889_56 : Segment (row889.fastSlot terminal889) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part889_60 : Segment (row889.fastSlot terminal889) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay889 : row889.run terminal889 = true :=
  row889.run_of_fast_segment (by decide) terminal889 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part889_0 part889_4) (combine part889_8 part889_12)) (combine (combine part889_16 part889_20) (combine part889_24 part889_28))) (combine (combine (combine part889_32 part889_36) (combine part889_40 part889_44)) (combine (combine part889_48 part889_52) (combine part889_56 part889_60))))

end Levine.RankThreeLowCharts
