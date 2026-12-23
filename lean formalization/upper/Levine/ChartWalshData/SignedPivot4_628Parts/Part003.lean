import Levine.ChartWalshData.SignedPivot4_628Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_628

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 2 0

def blocks := masks 8 2 [
  0x2c0082,
  0xfd]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x31003100390039, fill 0x550155012a812a81⟩,
  ⟨fill 0xf200f200fa006c, fill 0x6b026b0214820688⟩,
  ⟨fill 0x64006400640018, fill 0x7908790879087f84⟩,
  ⟨fill 0x80008008000f2, fill 0x7f807f800c106b02⟩], [
  ⟨0, 1, fill 0x19f819f814580e34⟩,
  ⟨0, 2, fill 0xda00da01890052a⟩,
  ⟨0, 3, fill 0xcc80394⟩,
  ⟨1, 2, fill 0x13a013a004d10921⟩,
  ⟨1, 3, fill 0x10890394⟩,
  ⟨2, 3, fill 0x65306531c410000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_628
