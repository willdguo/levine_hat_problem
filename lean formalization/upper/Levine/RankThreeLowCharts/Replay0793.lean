import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data40

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal793 (_ : Nat) (_ : List Nat) := false

theorem tags793 : row793.agrees = true := by kernel_check_true

private theorem part793_0 : Segment (row793.fastSlot terminal793) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part793_4 : Segment (row793.fastSlot terminal793) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part793_8 : Segment (row793.fastSlot terminal793) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part793_12 : Segment (row793.fastSlot terminal793) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part793_16 : Segment (row793.fastSlot terminal793) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part793_20 : Segment (row793.fastSlot terminal793) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part793_24 : Segment (row793.fastSlot terminal793) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part793_28 : Segment (row793.fastSlot terminal793) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part793_32 : Segment (row793.fastSlot terminal793) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part793_36 : Segment (row793.fastSlot terminal793) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part793_40 : Segment (row793.fastSlot terminal793) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part793_44 : Segment (row793.fastSlot terminal793) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part793_48 : Segment (row793.fastSlot terminal793) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part793_52 : Segment (row793.fastSlot terminal793) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part793_56 : Segment (row793.fastSlot terminal793) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part793_60 : Segment (row793.fastSlot terminal793) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay793 : row793.run terminal793 = true :=
  row793.run_of_fast_segment (by decide) terminal793 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part793_0 part793_4) (combine part793_8 part793_12)) (combine (combine part793_16 part793_20) (combine part793_24 part793_28))) (combine (combine (combine part793_32 part793_36) (combine part793_40 part793_44)) (combine (combine part793_48 part793_52) (combine part793_56 part793_60))))

end Levine.RankThreeLowCharts
