import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data38
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal697 (_ : Nat) (s : List Nat) := index697.lookupStars (RankThreeLowData.stars 697) s

theorem tags697 : row697.agrees = true := by kernel_check_true

private theorem part697_0 : Segment (row697.fastSlot terminal697) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part697_4 : Segment (row697.fastSlot terminal697) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part697_8 : Segment (row697.fastSlot terminal697) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part697_12 : Segment (row697.fastSlot terminal697) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part697_16 : Segment (row697.fastSlot terminal697) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part697_20 : Segment (row697.fastSlot terminal697) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part697_24 : Segment (row697.fastSlot terminal697) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part697_28 : Segment (row697.fastSlot terminal697) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part697_32 : Segment (row697.fastSlot terminal697) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part697_36 : Segment (row697.fastSlot terminal697) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part697_40 : Segment (row697.fastSlot terminal697) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part697_44 : Segment (row697.fastSlot terminal697) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part697_48 : Segment (row697.fastSlot terminal697) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part697_52 : Segment (row697.fastSlot terminal697) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part697_56 : Segment (row697.fastSlot terminal697) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part697_60 : Segment (row697.fastSlot terminal697) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay697 : row697.run terminal697 = true :=
  row697.run_of_fast_segment (by decide) terminal697 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part697_0 part697_4) (combine part697_8 part697_12)) (combine (combine part697_16 part697_20) (combine part697_24 part697_28))) (combine (combine (combine part697_32 part697_36) (combine part697_40 part697_44)) (combine (combine part697_48 part697_52) (combine part697_56 part697_60))))

end Levine.RankThreeLowCharts
