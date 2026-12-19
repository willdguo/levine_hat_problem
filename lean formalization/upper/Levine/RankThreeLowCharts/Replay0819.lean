import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data41

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal819 (_ : Nat) (_ : List Nat) := false

theorem tags819 : row819.agrees = true := by kernel_check_true

private theorem part819_0 : Segment (row819.fastSlot terminal819) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part819_4 : Segment (row819.fastSlot terminal819) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part819_8 : Segment (row819.fastSlot terminal819) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part819_12 : Segment (row819.fastSlot terminal819) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part819_16 : Segment (row819.fastSlot terminal819) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part819_20 : Segment (row819.fastSlot terminal819) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part819_24 : Segment (row819.fastSlot terminal819) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part819_28 : Segment (row819.fastSlot terminal819) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part819_32 : Segment (row819.fastSlot terminal819) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part819_36 : Segment (row819.fastSlot terminal819) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part819_40 : Segment (row819.fastSlot terminal819) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part819_44 : Segment (row819.fastSlot terminal819) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part819_48 : Segment (row819.fastSlot terminal819) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part819_52 : Segment (row819.fastSlot terminal819) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part819_56 : Segment (row819.fastSlot terminal819) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part819_60 : Segment (row819.fastSlot terminal819) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay819 : row819.run terminal819 = true :=
  row819.run_of_fast_segment (by decide) terminal819 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part819_0 part819_4) (combine part819_8 part819_12)) (combine (combine part819_16 part819_20) (combine part819_24 part819_28))) (combine (combine (combine part819_32 part819_36) (combine part819_40 part819_44)) (combine (combine part819_48 part819_52) (combine part819_56 part819_60))))

end Levine.RankThreeLowCharts
