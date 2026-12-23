import Levine.ChartWalshData.SignedPivot4_2471Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_2471

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 4 0

def blocks := masks 8 4 [
  0xdd00dd00dd00dd00dd00dd00dd009c00290078009600a500b4009300b100a1]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0xaa00aa00aa00aa00aa00aa00aa00d100aa00d100d100a200d10011000800a2, fill 0x34823482348234823482348234827b4134827b417b414b027b4155417f804b02⟩,
  ⟨fill 0x11001100110011001100110011006200d90062000800d100080008001100b4, fill 0x5541554155415541554155415541650204c165027f807b417f807f8055415508⟩,
  ⟨fill 0xf800f800f800f800f800f800f800f000e800b400f0000800e000f000e00008, fill 0x51d051d051d051d051d051d051d02e5051c455082e507f802e442e502e447f80⟩,
  ⟨fill 0xe000000000000000e0, fill 0x2e440000000000002e44⟩], [
  ⟨0, 1, fill 0x10dc10dc10dc10dc10dc10dc10dc245c10dc150c067e0314067e067e067e0780⟩,
  ⟨0, 2, fill 0x164d164d164d164d164d164d164d25a206e125a20780031407800780057b031c⟩,
  ⟨0, 3, fill 0x780⟩,
  ⟨1, 2, fill 0x16a216a216a216a216a216a216a221e516a231050345056a0359056707800537⟩,
  ⟨1, 3, fill 0x7800000000000000780⟩,
  ⟨2, 3, fill 0x341000000000000062b⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2471


namespace Levine.ChartWalshPrice.SignedPivot4_2471

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 2471 4 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2471


namespace Levine.ChartWalshPrice.SignedPivot4_2471

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def blockGate (a b : ℕ) := decide (a < 16) && (lane 8 a blocks == b)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2471


namespace Levine.ChartWalshPrice.SignedPivot4_2471

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem blockGate_ok : Pivot.Spaces.Safe 4 2471 blockGate :=
  LocalDoubleCut.Polar.Batch.safe patterns4 casesByBlock noGraph




end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2471
