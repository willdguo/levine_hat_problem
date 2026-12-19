import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data30
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal509 (_ : Nat) (s : List Nat) := index509.lookupStars (RankThreeLowData.stars 509) s

theorem tags509 : row509.agrees = true := by kernel_check_true

private theorem part509_0 : Segment (row509.fastSlot terminal509) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part509_4 : Segment (row509.fastSlot terminal509) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part509_8 : Segment (row509.fastSlot terminal509) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part509_12 : Segment (row509.fastSlot terminal509) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part509_16 : Segment (row509.fastSlot terminal509) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part509_20 : Segment (row509.fastSlot terminal509) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part509_24 : Segment (row509.fastSlot terminal509) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part509_28 : Segment (row509.fastSlot terminal509) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part509_32 : Segment (row509.fastSlot terminal509) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part509_36 : Segment (row509.fastSlot terminal509) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part509_40 : Segment (row509.fastSlot terminal509) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part509_44 : Segment (row509.fastSlot terminal509) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part509_48 : Segment (row509.fastSlot terminal509) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part509_52 : Segment (row509.fastSlot terminal509) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part509_56 : Segment (row509.fastSlot terminal509) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part509_60 : Segment (row509.fastSlot terminal509) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay509 : row509.run terminal509 = true :=
  row509.run_of_fast_segment (by decide) terminal509 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part509_0 part509_4) (combine part509_8 part509_12)) (combine (combine part509_16 part509_20) (combine part509_24 part509_28))) (combine (combine (combine part509_32 part509_36) (combine part509_40 part509_44)) (combine (combine part509_48 part509_52) (combine part509_56 part509_60))))

end Levine.RankThreeLowCharts
