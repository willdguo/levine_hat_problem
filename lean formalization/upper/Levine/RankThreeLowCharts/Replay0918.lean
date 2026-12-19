import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data43
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal918 (_ : Nat) (s : List Nat) := index918.lookupStars (RankThreeLowData.stars 918) s

theorem tags918 : row918.agrees = true := by kernel_check_true

private theorem part918_0 : Segment (row918.fastSlot terminal918) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part918_4 : Segment (row918.fastSlot terminal918) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part918_8 : Segment (row918.fastSlot terminal918) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part918_12 : Segment (row918.fastSlot terminal918) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part918_16 : Segment (row918.fastSlot terminal918) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part918_20 : Segment (row918.fastSlot terminal918) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part918_24 : Segment (row918.fastSlot terminal918) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part918_28 : Segment (row918.fastSlot terminal918) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part918_32 : Segment (row918.fastSlot terminal918) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part918_36 : Segment (row918.fastSlot terminal918) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part918_40 : Segment (row918.fastSlot terminal918) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part918_44 : Segment (row918.fastSlot terminal918) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part918_48 : Segment (row918.fastSlot terminal918) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part918_52 : Segment (row918.fastSlot terminal918) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part918_56 : Segment (row918.fastSlot terminal918) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part918_60 : Segment (row918.fastSlot terminal918) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay918 : row918.run terminal918 = true :=
  row918.run_of_fast_segment (by decide) terminal918 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part918_0 part918_4) (combine part918_8 part918_12)) (combine (combine part918_16 part918_20) (combine part918_24 part918_28))) (combine (combine (combine part918_32 part918_36) (combine part918_40 part918_44)) (combine (combine part918_48 part918_52) (combine part918_56 part918_60))))

end Levine.RankThreeLowCharts
