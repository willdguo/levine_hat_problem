import Levine.ChartWalshData.SignedPivot3_519Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot3_519

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 7 3 0

def blocks := masks 7 3 [
  0x260041007300750034003100310021,
  0x3c004a007a005c004a0014]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x110022001900110065004a007c0016, fill 0x554167222ac1554128091d8602c81e0a⟩,
  ⟨fill 0x620034003c00620016007c00420008, fill 0x6342792806a863421e0a02c862067f80⟩,
  ⟨fill 0x80008002a00680048003800110054, fill 0x7f807f8018a27aa47be07ed055417c0c⟩,
  ⟨fill 0x4800480000, fill 0x7be07be00000⟩], [
  ⟨0, 1, fill 0x7a00b9508a6520c2a2000004270242d⟩,
  ⟨0, 2, fill 0x362093c02ac42520a0a01e0427026a1⟩,
  ⟨0, 3, fill 0x4d002530000⟩,
  ⟨1, 2, fill 0x54903360a855059280d00c24270062b⟩,
  ⟨1, 3, fill 0xc242090000⟩,
  ⟨2, 3, fill 0x549405a0000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_519


namespace Levine.ChartWalshPrice.SignedPivot3_519

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 3 519 3 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_519


namespace Levine.ChartWalshPrice.SignedPivot3_519

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def blockGate (a b : ℕ) := decide (a < 8) && (lane 7 a blocks == b)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_519


namespace Levine.ChartWalshPrice.SignedPivot3_519

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem blockGate_ok : Pivot.Spaces.Safe 3 519 blockGate :=
  LocalDoubleCut.Polar.Batch.safe patterns3 casesByBlock noGraph




end Representatives

end Levine.ChartWalshPrice.SignedPivot3_519
