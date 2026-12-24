import Levine.ChartWalshData.SignedPivot4_4699Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_4699

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 3 0

def blocks := masks 8 3 [
  0x2e006b008800c700d4005300520011]

def casesByBlock : System 5 :=
  ⟨![
  ⟨fill 0x390031003100a200710031007100e2, fill 0x2b815401540123224021540140213702⟩,
  ⟨fill 0xe200f400ea000800e2000800080064, fill 0x3702290848827f8037027f807f806d18⟩,
  ⟨fill 0x2800ea00fc00b4000800e200e20031, fill 0x7ec0488256883d287f80370237025401⟩,
  ⟨fill 0x280088000000c0008000800000, fill 0x7ec03b8400005024440444040000⟩,
  ⟨fill 0x4800000000009000d000d00000, fill 0x6ba0000000004410503050300000⟩], [
  ⟨0, 1, fill 0x6f400000000057d45e8000044225481⟩,
  ⟨0, 2, fill 0x73e44c0000007c0417a141440a445e8⟩,
  ⟨0, 3, fill 0x442200000000441244220000⟩,
  ⟨0, 4, fill 0x44c0000000004422500600000000⟩,
  ⟨1, 2, fill 0x38928e00a94037714140000141415c6⟩,
  ⟨1, 3, fill 0x9a04289000011691159554b0000⟩,
  ⟨1, 4, fill 0x5481054d11690000⟩,
  ⟨2, 3, fill 0x2cb50ca10000116945d845d90000⟩,
  ⟨2, 4, fill 0x409500000000440751cc11690000⟩,
  ⟨3, 4, fill 0x59f0000000010a3548110a30000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4699


namespace Levine.ChartWalshPrice.SignedPivot4_4699

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 4699 3 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4699


namespace Levine.ChartWalshPrice.SignedPivot4_4699

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def blockGate (a b : ℕ) := decide (a < 8) && (lane 8 a blocks == b)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4699


namespace Levine.ChartWalshPrice.SignedPivot4_4699

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem blockGate_ok : Pivot.Spaces.Safe 4 4699 blockGate :=
  LocalDoubleCut.Polar.Batch.safe patterns4 casesByBlock noGraph




end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4699
