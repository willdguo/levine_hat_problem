import Levine.ChartWalshData.SignedPivot5_738Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot5_738

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 2 0

def blocks := masks 9 2 [
  0xfc00fc00dc0059]

def casesByBlock : System 5 :=
  ⟨![
  ⟨fill 0x92009200710152, fill 0x6002600254015f02⟩,
  ⟨fill 0x16c016c009200a4, fill 0x3e883e8860027e08⟩,
  ⟨fill 0x1d801d800a401b1, fill 0x408440847e086b01⟩,
  ⟨fill 0x48004801d80000, fill 0x7ec07ec040840000⟩,
  ⟨fill 0x480000, fill 0x7ec00000⟩], [
  ⟨0, 1, fill 0x61e161e1646c2325⟩,
  ⟨0, 2, fill 0x61e161e12222266c⟩,
  ⟨0, 3, fill 0x613c613c45c20000⟩,
  ⟨0, 4, fill 0x38c0000⟩,
  ⟨1, 2, fill 0x61e161e106010706⟩,
  ⟨1, 3, fill 0x21b721b761e10000⟩,
  ⟨1, 4, fill 0x38c0000⟩,
  ⟨2, 3, fill 0x408b408b24230000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_738
