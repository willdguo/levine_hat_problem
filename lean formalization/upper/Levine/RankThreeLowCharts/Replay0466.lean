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

def terminal466 (_ : Nat) (s : List Nat) := index466.lookupStars (RankThreeLowData.stars 466) s

theorem tags466 : row466.agrees = true := by kernel_check_true

private theorem part466_0 : Segment (row466.fastSlot terminal466) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part466_4 : Segment (row466.fastSlot terminal466) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part466_8 : Segment (row466.fastSlot terminal466) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part466_12 : Segment (row466.fastSlot terminal466) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part466_16 : Segment (row466.fastSlot terminal466) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part466_20 : Segment (row466.fastSlot terminal466) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part466_24 : Segment (row466.fastSlot terminal466) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part466_28 : Segment (row466.fastSlot terminal466) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part466_32 : Segment (row466.fastSlot terminal466) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part466_36 : Segment (row466.fastSlot terminal466) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part466_40 : Segment (row466.fastSlot terminal466) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part466_44 : Segment (row466.fastSlot terminal466) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part466_48 : Segment (row466.fastSlot terminal466) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part466_52 : Segment (row466.fastSlot terminal466) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part466_56 : Segment (row466.fastSlot terminal466) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part466_60 : Segment (row466.fastSlot terminal466) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay466 : row466.run terminal466 = true :=
  row466.run_of_fast_segment (by decide) terminal466 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part466_0 part466_4) (combine part466_8 part466_12)) (combine (combine part466_16 part466_20) (combine part466_24 part466_28))) (combine (combine (combine part466_32 part466_36) (combine part466_40 part466_44)) (combine (combine part466_48 part466_52) (combine part466_56 part466_60))))

end Levine.RankThreeLowCharts
